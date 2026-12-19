
# Contributing to RepeatScan

Thanks for your interest in improving RepeatScan.

Contributions that improve accuracy, reliability, documentation, and usability are welcome.

## How to contribute

1. Fork the repository.
2. Create a feature branch.
3. Make your changes.
4. Run the available tests.
5. Submit a pull request with a clear description.

## Development guidelines

- Keep the skill instructions clear and practical.
- Do not introduce unsupported prediction claims.
- Preserve evidence references for ranked concepts.
- Do not silently guess unreadable examination content.
- Keep different examination boards separate.
- Update documentation when scoring rules change.
- Add tests for changes to scoring or installation.

## Testing

Run:

```bash
bash test/test_install.sh

python -m unittest discover -s test -p "test_*.py" -v
```

## Pull requests

Include:

- What changed.
- Why the change is necessary.
- Files affected.
- Tests performed.
- Any known limitations.

Keep pull requests focused on one improvement whenever possible.

## Reporting issues

When reporting a bug, include:

- Expected behavior.
- Actual behavior.
- Steps to reproduce.
- Relevant sample inputs, with private information removed.

Thank you for helping improve RepeatScan.
