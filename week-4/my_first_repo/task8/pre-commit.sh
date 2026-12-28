#!/bin/sh

echo "Running pre-commit hook..."

if git grep --cached -n -E 'print[[:space:]]*\(.*DEBUG|breakpoint[[:space:]]*\(|pdb\.set_trace[[:space:]]*\(' -- '*.py'
then
    echo "ERROR: Debug statements detected."
    echo "Remove debug statements before committing."
    exit 1
fi

echo "Pre-commit validation passed."
exit 0
