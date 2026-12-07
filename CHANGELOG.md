# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-07

### Added

- Message app for the TC002 (52×16): a Message that scrolls past a fixed
  16×16 Icon, entering on the right and leaving on the left.
- Repeats: the minimum number of Run-throughs per Turn. A Turn also lasts at least
  the clock's app time and always ends after a complete Run-through.
- Color modes: Single color, Static gradient, Running gradient and Rainbow, with
  three gradient colors and a color speed.
- Selectable font, Uppercase switch, scroll speed, Background color.
- Optional Icon (empty = full-width Message) and optional Divider line with its own color.
- The app skips its turn when the Message is empty.
- `upload.sh` to install the script over the clock's HTTP API.

[Unreleased]: https://github.com/LordOfTheSnow/awtrixng_message/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/LordOfTheSnow/awtrixng_message/releases/tag/v1.0.0
