import { test as teardown } from '@playwright/test';
import { dockerManager } from '../shared/docker-manager.js';

teardown('teardown', async () =>
{
    await dockerManager.cleanup();
});