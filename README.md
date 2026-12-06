<p align="center">
  <img src="assets/banner.svg" alt="Advent of Code — 2020 in Go, 2026 in Odin" width="100%">
</p>

<h1 align="center">🎄 Advent of Code</h1>

<p align="center">
  My solutions to <a href="https://adventofcode.com/">Advent of Code</a>, grouped by year.
</p>

<p align="center">
  <a href="2020/"><img src="https://img.shields.io/badge/2020-Go-00ADD8?style=for-the-badge&logo=go&logoColor=white" alt="2020 · Go"></a>
  <a href="2026/"><img src="https://img.shields.io/badge/2026-Odin-5B5BD6?style=for-the-badge" alt="2026 · Odin"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/matheuscumpian/adventofcode?style=for-the-badge&color=2ea043" alt="MIT License"></a>
  <a href="https://github.com/matheuscumpian/adventofcode/commits/main"><img src="https://img.shields.io/github/last-commit/matheuscumpian/adventofcode?style=for-the-badge&color=58a6ff" alt="Last commit"></a>
</p>

## Overview

| Year | Language | Solutions | Folder |
| :--- | :--- | :--- | :--- |
| 2020 | Go | Days 1–5 | [`2020/`](2020/) |
| 2026 | Odin | Days 1–3 · day 4 in progress | [`2026/`](2026/) |

## 2020 — Go

<p align="center">
  <img src="assets/2020-calendar.svg" alt="2020 calendar with days 1–5 solved" width="620">
</p>

For this year, I chose **Go** as my main language. All solutions are 100% mine, without any external code.

| Day | Puzzle | Solution | Status |
| :---: | :--- | :--- | :---: |
| 1 | [Report Repair](https://adventofcode.com/2020/day/1) | [`day-1/`](2020/day-1) | ✅ |
| 2 | [Password Philosophy](https://adventofcode.com/2020/day/2) | [`day-2/`](2020/day-2) | ✅ |
| 3 | [Toboggan Trajectory](https://adventofcode.com/2020/day/3) | [`day-3/`](2020/day-3) | ✅ |
| 4 | [Passport Processing](https://adventofcode.com/2020/day/4) | [`day-4/`](2020/day-4) | ✅ |
| 5 | [Binary Boarding](https://adventofcode.com/2020/day/5) | [`day-5/`](2020/day-5) | ✅ |

## 2026 — Odin

<p align="center">
  <img src="assets/2026-calendar.svg" alt="2026 calendar with days 1–3 solved and day 4 in progress" width="620">
</p>

The 2026 puzzles are solved in **[Odin](https://odin-lang.org/)**. Inputs for solved days are committed so each solution runs as-is; build outputs are ignored.

| Day | Puzzle | Solution | Status |
| :---: | :--- | :--- | :---: |
| 1 | [Dusty Shed](https://adventofcode.com/2026/day/1) | [`day1.odin`](2026/day1.odin) | ✅ |
| 2 | [Fulminating Farmland](https://adventofcode.com/2026/day/2) | [`day2.odin`](2026/day2.odin) | ✅ |
| 3 | [Foggy Forest](https://adventofcode.com/2026/day/3) | [`day3.odin`](2026/day3.odin) | ✅ |
| 4 | [Perilous Pier](https://adventofcode.com/2026/day/4) | [`day4.odin`](2026/day4.odin) | 🚧 |

## Running

### 2020 — Go

```sh
cd 2020/day-1
go run main.go
```

### 2026 — Odin

```sh
cd 2026
odin run day1.odin -file
```

## Repository layout

```text
.
├── 2020/        # Go solutions, one folder per day
├── 2026/        # Odin solutions and puzzle inputs
├── assets/      # README banner and calendars
├── LICENSE
└── README.md
```

## About Advent of Code

[Advent of Code](https://adventofcode.com/) is an Advent calendar of small programming puzzles for a variety of skill sets and skill levels that can be solved in any programming language you like. One puzzle is released each day from December 1st to 25th, in two parts.

Advent of Code is created by [Eric Wastl](https://github.com/topaz) and is 100% free. If you enjoy it, consider [supporting it](https://adventofcode.com/about).

## License

[MIT](LICENSE)
