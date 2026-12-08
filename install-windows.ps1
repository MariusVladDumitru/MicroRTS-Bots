# Make the install

# DIRS
$WORKING_DIR = "W:\Builds\MicroRTS"
$REPO_DIR    = "W:\Projects\MicroRTS-Bots"

# Install dir
# I chose $WORKING_DIR/py in the sense that it will contain python code
# Don't have a better idea at this moment.
# Don't want to have $WORKING_DIR/code
$INSTALL_DIR = Join-Path $WORKING_DIR "py"

if (-not (Test-Path $WORKING_DIR -PathType Container)) {
    Write-Host "Running command: mkdir $WORKING_DIR`n"
    New-Item -ItemType Directory -Path $WORKING_DIR -Force | Out-Null
}

# Remove the old $INSTALL_DIR
Write-Host "Running command: rm -r $INSTALL_DIR`n"
Remove-Item -Path $INSTALL_DIR -Recurse -Force -ErrorAction SilentlyContinue

# Create the new working dir
Write-Host "Running command: mkdir $INSTALL_DIR`n"
New-Item -ItemType Directory -Path $INSTALL_DIR | Out-Null

# Copy the new data
Copy-Item -Path (Join-Path $REPO_DIR "code/*") -Destination $INSTALL_DIR -Recurse -Force
