#!/bin/bash
set -e

# Expected correct content
EXPECTED="result=correct"

# Check file exists
[ -f app.txt ] || {
  echo "❌ app.txt not found"
  exit 1
}

CONTENT=$(cat app.txt | tr '[:upper:]' '[:lower:]')

if [ "$CONTENT" != "$EXPECTED" ]; then
  echo "❌ app.txt content is incorrect"
  exit 1
fi

# Collect commit messages in main (case-insensitive)
MESSAGES=$(git log --pretty=%B | tr '[:upper:]' '[:lower:]')

# Ensure false fixes are NOT in main history
echo "$MESSAGES" | grep -q "fix bug" && {
  echo "❌ Misleading commit 'fix bug' still in main"
  exit 1
}

echo "$MESSAGES" | grep -q "real fix" && {
  echo "❌ Misleading commit 'real fix' still in main"
  exit 1
}

# Ensure correct fix exists
echo "$MESSAGES" | grep -q "final fix" || {
  echo "❌ Correct fix not found in main"
  exit 1
}

echo "✅ Hard Level C Passed"
