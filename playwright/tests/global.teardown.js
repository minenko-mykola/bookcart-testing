import { test as teardown } from '@playwright/test';
import { dockerManager } from '../shared/docker-manager.js';
import axios from 'axios';

teardown('teardown', async () => {
    await dockerManager.cleanup();

    const url = 'http://localhost:8080';
    const timeout = 60_000;
    const interval = 3_000;
    const startTime = Date.now();

    while (Date.now() - startTime < timeout) {
        try {
            await axios.get(url, {
                timeout: 2_000
            });
        } catch {
            console.log('Docker services successfully stopped');
            return;
        }

        await new Promise(resolve => setTimeout(resolve, interval));
    }

    throw new Error(`Docker services did not stop within ${timeout} ms`);
});