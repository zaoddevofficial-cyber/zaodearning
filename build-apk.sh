#!/bin/bash
# Build APK using workspace drive

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== ZAOD Earning APK Build Script ===${NC}"

# Setup paths
WORKSPACE="/media/zainali/LINUX LITE/zaod earning"
FLUTTER_DIR="$WORKSPACE/flutter_sdk/flutter"
PROJECT_DIR="$WORKSPACE"

# Create fake git in a location that supports executable permissions
echo -e "${YELLOW}Setting up build environment...${NC}"

# Create temporary directory for executables
mkdir -p "$PROJECT_DIR/build-tools"

# Copy git script and make it executable
cat > "$PROJECT_DIR/build-tools/git" << 'GITEOF'
#!/bin/bash
if [[ "$1" == "--version" ]] || [[ "$1" == "-v" ]]; then
    echo "git version 2.43.0"
    exit 0
fi
if [[ "$1" == "rev-parse" ]] && [[ "$2" == "--abbrev-ref" ]] && [[ "$3" == "HEAD" ]]; then
    echo "stable"
    exit 0
fi
if [[ "$1" == "log" ]]; then
    echo "fake-commit-hash"
    exit 0
fi
if [[ "$1" == "rev-parse" ]] && [[ "$2" == "HEAD" ]]; then
    echo "fake-revision-hash-1234567890"
    exit 0
fi
if [[ "$1" == "status" ]] || [[ "$1" == "diff" ]]; then
    exit 0
fi
exit 0
GITEOF

chmod +x "$PROJECT_DIR/build-tools/git"

# Export PATH
export PATH="$PROJECT_DIR/build-tools:$FLUTTER_DIR/bin:$PATH"

# Test git
echo -e "${YELLOW}Testing git...${NC}"
if ! git --version > /dev/null 2>&1; then
    echo -e "${RED}Git not working!${NC}"
    exit 1
fi
echo -e "${GREEN}Git OK: $(git --version)${NC}"

# Go to project directory
cd "$PROJECT_DIR"

# Get Flutter dependencies
echo -e "${YELLOW}Getting Flutter dependencies...${NC}"
bash "$FLUTTER_DIR/bin/flutter" pub get
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to get dependencies!${NC}"
    exit 1
fi

# Build APK
echo -e "${YELLOW}Building APK (this may take several minutes)...${NC}"
bash "$FLUTTER_DIR/bin/flutter" build apk --release

if [ $? -eq 0 ]; then
    echo -e "${GREEN}=== Build Successful! ===${NC}"
    echo -e "${GREEN}APK Location: $PROJECT_DIR/build/app/outputs/flutter-apk/app-release.apk${NC}"
    ls -lh "$PROJECT_DIR/build/app/outputs/flutter-apk/app-release.apk" 2>/dev/null || echo "APK file not found at expected location"
else
    echo -e "${RED}=== Build Failed! ===${NC}"
    exit 1
fi
