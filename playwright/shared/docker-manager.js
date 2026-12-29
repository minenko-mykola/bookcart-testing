import { spawn } from 'node:child_process';

class DockerManager {
    constructor(composeFile) {
        this.composeFile = composeFile;
        this.process = null;
    }

    start() {
        if (this.process) {
            throw new Error('Docker Compose is already running');
        }

        this.process = spawn(
            'docker',
            ['compose', '-f', this.composeFile, 'up', '--build'],
            { stdio: 'ignore' }
        );

        this.process.on('exit', () => {
            this.process = null;
        });

        return this.process;
    }

    stop() {
        if (!this.process) return;

        this.process.kill('SIGTERM');
        this.process = null;
    }

    cleanup() {
        return new Promise((resolve, reject) => {
            const process = spawn(
                'docker',
                ['compose', '-f', this.composeFile, 'down'],
                { stdio: 'ignore' }
            );

            process.on('error', reject);

            process.on('exit', (code) => {
                if (code === 0) {
                    resolve();
                } else {
                    reject(new Error(`Docker Compose down failed with code ${code}`));
                }
            });
        });
    }
}

export const dockerManager = new DockerManager("../Docker/docker-compose.test.yml");