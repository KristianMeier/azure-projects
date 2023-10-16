# Define the path to the parent folder
$parentFolder = "/Users/kristianmeier/Downloads"

# Get a list of all subfolders in the parent folder
$subfolders = Get-ChildItem -Path $parentFolder -Directory

# Loop through each subfolder and copy its contents to the parent folder
foreach ($subfolder in $subfolders) {
    # Define the destination path (parent folder) for copying
    $destinationPath = Join-Path -Path $parentFolder -ChildPath $subfolder.Name

    # Check if the source and destination paths are the same
    if ($subfolder.FullName -ne $destinationPath) {
        # Copy the contents of the subfolder to the parent folder
        Copy-Item -Path "$($subfolder.FullName)/*" -Destination $destinationPath -Recurse -Force
    }
}

# Output a message to indicate that the operation is complete
Write-Host "Folders copied successfully!"





