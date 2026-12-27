// @ts-check
import { test, expect } from '@playwright/test';
import { beforeEach } from '../shared/beforeEach.js';
import { afterEach } from '../shared/afterEach.js';

test.beforeEach(async () => {
  await beforeEach();
})

test('is avialable', async ({ page }) => {
  await page.goto('');

  await page.locator('mat-list-item').filter({ hasText: 'Software Engineering' }).click();

  await page.getByRole('link', { name: 'The Art of API Design' }).click();

  await expect(page).toHaveURL("http://localhost:8080/books/details/3")
});

test.beforeEach(async () => {
  await afterEach();
})