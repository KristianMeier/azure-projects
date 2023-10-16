# Define the path to the parent folder
$parentFolder = "/Users/kristianmeier/Downloads"

# Get the current date in the format "YYYY-MM-DD"
$currentDate = Get-Date -Format "yyyy-MM-dd"

# Define the path for the new folder
$destinationFolder = Join-Path -Path $parentFolder -ChildPath "ios-pictures-$currentDate"

# Create the destination folder if it doesn't exist
if (-not (Test-Path -Path $destinationFolder)) {
    New-Item -Path $destinationFolder -ItemType Directory
}

# Get a list of all files in the subfolders
$files = Get-ChildItem -Path $parentFolder -File -Recurse

# Loop through each file and copy it to the destination folder
foreach ($file in $files) {
    # Define the destination path (including the new folder name)
    $destinationPath = Join-Path -Path $destinationFolder -ChildPath $file.Name

    # Copy the file to the destination folder
    Copy-Item -Path $file.FullName -Destination $destinationPath -Force
}

# Output a message to indicate that the operation is complete
Write-Host "Files copied successfully to $destinationFolder"
