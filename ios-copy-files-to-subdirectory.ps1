# Define the path to the parent folder
$parentFolder = "/Users/kristianmeier/Downloads"

# Get a list of all files in the subfolders
$files = Get-ChildItem -Path $parentFolder -File -Recurse

# Loop through each file and copy it to the parent folder
foreach ($file in $files) {
    # Define the destination path (parent folder) for copying
    $destinationPath = Join-Path -Path $parentFolder -ChildPath $file.Name

    # Copy the file to the parent folder
    Copy-Item -Path $file.FullName -Destination $destinationPath -Force
}

# Output a message to indicate that the operation is complete
Write-Host "Files copied successfully!"
