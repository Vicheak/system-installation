#!/bin/bash

# **Important:**
# * This script assumes you are in the root directory of your Git repository.
# * It's recommended to review the changes with `git status` before running this script.

# Function to perform git add, commit, and push
git_add_commit_push() {
  local commit_message="$1"
  local remote="${2:-origin}" # Default to 'origin' if no remote is provided
  local branch="${3:-$(git rev-parse --abbrev-ref HEAD)}" # Default to current branch

  # Check if a commit message is provided
  if [ -z "$commit_message" ]; then
    echo "Error: Commit message is required."
    return 1
  fi

  # Add all changes (or you can specify files/directories)
  git add .

  # Check if there are any changes to commit
  if ! git diff --cached --quiet; then
    # Commit the changes with the provided message
    git commit -m "$commit_message"
    if [ $? -ne 0 ]; then
      echo "Error: Git commit failed."
      return 1
    fi

    # Push the changes to the specified remote and branch
    git push "$remote" "$branch"
    if [ $? -ne 0 ]; then
      echo "Error: Git push failed."
      return 1
    fi

    echo "Successfully committed and pushed changes to $remote/$branch."
    return 0
  else
    echo "No changes to commit."
    return 0
  fi
}

# Get the commit message from the user
read -p "Enter your commit message: " commit_message

# Get the remote (optional)
read -p "Enter the remote name (default: origin): " remote
if [ -z "$remote" ]; then
    remote="origin"
fi

# Get the branch (optional)
read -p "Enter the branch name (default: current branch): " branch
if [ -z "$branch" ]; then
    branch="$(git rev-parse --abbrev-ref HEAD)"
fi

# Perform the git operations
git_add_commit_push "$commit_message" "$remote" "$branch"

if [ $? -eq 0 ]; then
  echo "Git operations successful."
else
  echo "Git operations failed."
fi

exit 0
