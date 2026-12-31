# Contributing to PaySafe

Thank you for contributing to **PaySafe** (`com.paysafe.app`)!

## Development Workflow
1. Fork or branch from `master`.
2. Keep changes organized under the appropriate `lib/` folder (`models`, `screens`, `services`, `utils`, `widgets`, `state`, `theme`, `data`).
3. Ensure zero `dart:io` imports in UI/service code so both Android and Web builds stay compatible.
4. Run quality checks before opening a pull request:
   ```bash
   flutter pub get
   flutter analyze
   flutter test
   ```
5. Use clear conventional commit messages (`feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`).

## Reporting Security Issues
Never include real UPI PINs, bank credentials, or personal transaction records in issues or pull requests.
