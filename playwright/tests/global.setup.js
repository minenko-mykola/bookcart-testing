import { test as setup } from '@playwright/test';
import { dockerManager } from '../shared/docker-manager.js';
import {sequelizeManager} from "../shared/sequelize-manager.js";
import axios from 'axios';

setup('setup', async () => {

    await dockerManager.start();

    const url = 'http://localhost:8080';
    const timeout = 60_000;
    const interval = 3_000;
    const startTime = Date.now();

    while (Date.now() - startTime < timeout) {
        try {
            const response = await axios.get(url, {
                timeout: 2_000
            });

            if (response.status === 200) {
                console.log('Docker services are ready');
                return;
            }
        } catch {
            // Service is not ready yet
        }

        await new Promise(resolve => setTimeout(resolve, interval));
    }

    await sequelizeManager.connect();

    throw new Error(`Service did not become ready within ${timeout} ms`);
});