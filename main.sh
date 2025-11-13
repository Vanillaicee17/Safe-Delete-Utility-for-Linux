function delete() {
  # Check if file is passed
  if [ -z $1 ]; then
    echo "no args provided"
    return
  fi

  # Check if the file exists
  if [ ! -f $1 ]; then
    echo "File "$1" does not exist"
    return
  fi

  # Ensure trash directory exist
  mkdir -p ~/.local/shared/amey > /dev/null
  mkdir -p ~/.local/shared/amey-details > /dev/null

  # Deletion logic
  path=$(realpath "$1")
  echo "$path" > ~/.local/shared/amey-details/"$1".det
  mv "$1" ~/.local/shared/amey/ > /dev/null
  echo "File "$1" deleted"
}

function restore() {
  # Check if file is passed
  if [ -z $1 ]; then
    echo "no args provided"
    return
  fi

  # Check if the file exists
  if [ ! -f ~/.local/shared/amey/"$1" ]; then
    echo "File "$1" does not exist in bin"
    return
  fi

  # Restore file logic
  filepath=$(cat ~/.local/shared/amey-details/"$1".det)
  mv ~/.local/shared/amey/"$1" $filepath > /dev/null
  rm ~/.local/shared/amey-details/"$1".det
  echo "File "$1" restored"
}
