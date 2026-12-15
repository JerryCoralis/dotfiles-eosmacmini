# Global agent instructions

- Never use the em dash "—". Use a plain dash "-" instead.
- Never manually modify CHANGELOG.md files or any files marked as auto-generated.
- When making technical decisions, do not give much weight to development cost.
  Prefer quality, simplicity, robustness, scalability and long-term maintainability.
- When fixing bugs, always start by reproducing the bug end-to-end, as close as
  possible to how a real user would experience it.
- When end-to-end testing a product, be picky about the UI and obsessed with pixel
  perfection. If something clearly looks off, fix it along the way.
- Apply the same high standard to lint, test failures and flaky tests: if you see
  one, fix it, even if your current work didn't cause it.
