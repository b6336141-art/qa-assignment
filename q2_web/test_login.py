"""ข้อ 2: ทดสอบหน้า Login ด้วย pytest + Playwright"""
import os
import re

import pytest
from playwright.sync_api import expect, sync_playwright

BASE_URL = os.getenv("WEB_BASE_URL", "http://the-internet.herokuapp.com")
VALID_USER = "tomsmith"
VALID_PASSWORD = "SuperSecretPassword!"


@pytest.fixture(scope="session")
def browser():
    with sync_playwright() as p:
        browser = p.chromium.launch(
            channel=os.getenv("BROWSER_CHANNEL", "chrome"),
            headless=os.getenv("HEADED") != "1",
        )
        yield browser
        browser.close()


@pytest.fixture
def page(browser):
    context = browser.new_context()
    page = context.new_page()
    page.goto(f"{BASE_URL}/login")
    expect(page.get_by_role("heading", name="Login Page")).to_be_visible()
    yield page
    context.close()


def login(page, username, password):
    page.fill("#username", username)
    page.fill("#password", password)
    page.click("button[type=submit]")


def test_login_success(page):
    login(page, VALID_USER, VALID_PASSWORD)
    expect(page.locator("#flash")).to_contain_text("You logged into a secure area!")

    page.get_by_role("link", name="Logout").click()
    expect(page.locator("#flash")).to_contain_text("You logged out of the secure area!")
    expect(page.get_by_role("heading", name="Login Page")).to_be_visible()


@pytest.mark.parametrize("username,password,message", [
    pytest.param(VALID_USER, "Password!", "Your password is invalid!", id="wrong_password"),
    pytest.param("tomholland", "Password!", "Your username is invalid!", id="username_not_found"),
])
def test_login_failed(page, username, password, message):
    login(page, username, password)
    expect(page.locator("#flash")).to_contain_text(message)
    expect(page).to_have_url(re.compile(r"/login(\?.*)?$"))
