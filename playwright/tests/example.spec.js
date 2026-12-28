// @ts-check
import { test, expect } from '@playwright/test';
import { beforeEach } from '../shared/beforeEach.js';
import { afterEach } from '../shared/afterEach.js';
import {sequelizeManager} from "../shared/sequelize-manager";

test.beforeEach(async () => {
  await beforeEach();
})

test('is avialable', async ({ page }) => {
  await page.goto('/');

  await page.locator('mat-list-item').filter({ hasText: 'Software Engineering' }).click();

  await page.getByRole('link', { name: 'The Art of API Design' }).click();

  await expect(page).toHaveURL("http://localhost:8080/books/details/3")
});

test('have the same price', async ({ page }) => {

  await sequelizeManager.backupToSamePrice();

  await page.goto('/');
  await page.pause();
})

test('is empty', async ({ page }) => {

  await sequelizeManager.backupToEmpty();

  await page.goto('/');
  await page.pause();
})

test.beforeEach(async () => {
  await afterEach();
})