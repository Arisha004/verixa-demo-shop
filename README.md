# Verixa Demo Shop

A small shop used as the staging app for [Verixa](https://github.com/farheenimam/Verixa). Open pull requests here:
Verixa scores each one for risk, and Run Now runs this repo's tests against the shop on staging.

Never deploy this to production. State lives in memory, so a restart starts clean.

## What is here

- `shop/app.py`: pages (home, login, products, cart, checkout) and a JSON API (`/api/health`, `/api/version`, login,
  products, cart, checkout). Demo account: `demo@shop.test` / `shop-demo-pass` (staging only, not a real secret).
- `tests/playwright/*.spec.ts`: 7 navigation and checkout tests.
- `tests/postman/demo-shop.postman_collection.json`: 8 API requests, each with a test script.

Upload both test folders to Verixa's **Test Library**.

## Run staging

    run_staging.bat

It starts the shop on http://localhost:8030 from the branch you have checked out, and reports that commit at
`/api/version`. Verixa compares it with a pull request's head commit:

- staging runs the PR's commit: the tests run and failures count;
- staging runs another commit: every test is "deployment pending", never a failure.

So to test a pull request: `git checkout <its branch>`, run `run_staging.bat`, then press **Run Now** in Verixa.

Known bugs can be switched on to check that Verixa catches them:

    set SHOP_BUGS=cart_total,checkout_500
    run_staging.bat

`cart_total` makes the total ignore quantities; `checkout_500` makes checkout fail with a server error.

## Try it

1. In Verixa, **Integrations**: connect this repository and a Jira project. Verixa adds the webhook itself.
2. Make a branch, change something in `shop/app.py`, push, open a pull request.
3. The pull request appears under **Risk Analysis > Pull Requests** with its risk score.
4. Check out the branch, run `run_staging.bat`, press **Run Now**. Real bugs become ticket drafts in **Jira Sync**.
