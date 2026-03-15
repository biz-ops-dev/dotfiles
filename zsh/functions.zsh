
# Git commit with message function
gc() {
  if [ $# -eq 0 ]; then
    git commit  # Open the default editor for the commit message
  else
    git commit -m "$*"  # Use the provided arguments as the commit message
  fi
}

gcp() {
  # Commit changes then push to remote repo
  if [ $# -eq 0 ]; then
    git commit  # Open the default editor for the commit message
  else
    git commit -m "$*"  # Use the provided arguments as the commit message
  fi

  # Check if the commit was successful
  if [ $? -eq 0 ]; then
    echo "Commit successful."

    # Check if there is a remote repository
    if git remote | grep -q 'origin'; then
      echo "Pushing to the remote repository..."
      git push origin
    else
      echo "No remote repository found. Skipping push."
    fi
  else
    echo "Commit failed."
  fi
}

# Note taking function
nn() {
  local output_file="~/notes.md"
  local current_date=$(date +"%Y-%m-%d")

  if ! grep -q "$current_date" "$output_file"; then
    echo -e "\n # $current_date" >> "$output_file"
  fi

  echo -e "\n $1" >> $output_file

  cat $output_file
}