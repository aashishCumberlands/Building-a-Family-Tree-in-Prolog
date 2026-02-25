# Family Tree in Prolog

A logic-based family tree program built in Prolog for Assignment 8 in Advanced Programming Languages.

## About

This program represents a three-generation family using Prolog facts and rules. It defines basic relationships like parent, male, and female, then uses logical inference to derive more complex relationships such as siblings, grandparents, cousins, uncles, aunts, ancestors, and descendants. The ancestor and descendant rules use recursion to trace indirect relationships across multiple generations.

## Family Structure

```
Generation 1:    John  ──  Mary
                  │           │
         ┌────────┴────┐      │
Generation 2:  James ── Linda    Susan ── Robert
               │                  │
          ┌────┴────┐        ┌───┴────┐
Generation 3: William  Lisa    David   Emma
              │                │
         ┌────┘           ┌───┘
Generation 4: Michael       Daniel
```

## Relationships Implemented

| Rule                | Description                           |
| ------------------- | ------------------------------------- |
| `father(X, Y)`      | X is the father of Y                  |
| `mother(X, Y)`      | X is the mother of Y                  |
| `child(X, Y)`       | X is a child of Y                     |
| `sibling(X, Y)`     | X and Y share a parent                |
| `grandparent(X, Y)` | X is the grandparent of Y             |
| `grandmother(X, Y)` | X is the grandmother of Y             |
| `grandfather(X, Y)` | X is the grandfather of Y             |
| `uncle(X, Y)`       | X is an uncle of Y                    |
| `aunt(X, Y)`        | X is an aunt of Y                     |
| `cousin(X, Y)`      | X and Y have parents who are siblings |
| `ancestor(X, Y)`    | X is an ancestor of Y (recursive)     |
| `descendant(X, Y)`  | X is a descendant of Y (recursive)    |

## How to Run

### Option 1: Online (SWISH)

1. Go to [https://swish.swi-prolog.org](https://swish.swi-prolog.org)
2. Paste the contents of `family_tree.pl` into the left editor panel
3. Type a query in the bottom-right query box (without `?-`) and click **Run!**

### Option 2: Local (SWI-Prolog)

1. Install SWI-Prolog from [https://www.swi-prolog.org](https://www.swi-prolog.org)
2. Open a terminal and run:
   ```
   swipl family_tree.pl
   ```
3. Enter queries at the `?-` prompt:
   ```prolog
   ?- ancestor(john, michael).
   true.
   ```

## Sample Queries

```prolog
% Who are John's children?
child(X, john).
% X = james ; X = susan

% Who is James's sibling?
sibling(X, james).
% X = susan

% Are William and David cousins?
cousin(william, david).
% true

% Who are all of John's descendants? (recursive)
descendant(X, john).
% X = james ; X = susan ; X = william ; X = lisa ; X = david ; X = emma ; X = michael ; X = daniel

% Who are Michael's ancestors? (recursive)
ancestor(X, michael).
% X = william ; X = sarah ; X = james ; X = linda ; X = john ; X = mary
```

## Author

Aashish Sapkota — Advanced Programming Languages — Jay Thom
