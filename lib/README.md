# Tip Calculator App

A Flutter bill and tip calculator with a live result. Built for InternCircle App Development Project 02.

## Features

- TextField for the bill amount (invalid or empty input is treated as 0)
- Slider for tip percentage, from 0 to 30
- Plus and minus buttons to split between people (never below 1)
- Live results with setState: tip, bill plus tip, tip per person and total per person
- All amounts shown with two decimals using toStringAsFixed(2)
- Calculation logic kept in a separate TipCalculator class with getters

## Run in DartPad

1. Open dartpad.dev and choose New, then Flutter.
2. Delete the sample code.
3. Paste the contents of lib/main.dart and press Run.

## Run locally

    flutter pub get
    flutter run

## Run the tests

    flutter test

## Test cases checked

| Bill | Tip | People | Expected per person | Result |
|------|-----|--------|---------------------|--------|
| 1000 | 10% | 4      | 275.00              | Pass   |
| 0    | 15% | 2      | 0.00                | Pass   |
| 500  | 0%  | 1      | 500.00              | Pass   |
| 200  | 10% | 0 (guarded as 1) | 220.00    | Pass   |
| empty or invalid text | any | any | treated as 0, no crash | Pass |

## What I learned

A StatefulWidget keeps data that changes. When setState runs, Flutter rebuilds the screen so the results update instantly.

## Author

Naveen Kumar
