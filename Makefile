# KLARY App Makefile
# Användning: make build, make install, make launch, make run

# Simulator ID för iPhone 16 Pro
SIMULATOR_ID = "6177D5F1-C21E-4664-AC08-5E5A907D9DE4"

# App bundle identifier
BUNDLE_ID = com.wifa.klary-app

# Build path (Xcode genererar denna automatiskt)
BUILD_PATH = /Users/wifa/Library/Developer/Xcode/DerivedData/klary-app-ambvwacrmtzvgxeqmujmxpeldmmj/Build/Products/Debug-iphonesimulator/klary-app.app

# Xcode project
PROJECT = klary-app.xcodeproj
SCHEME = klary-app
DESTINATION = 'platform=iOS Simulator,name=iPhone 16 Pro'

.PHONY: build install launch run clean help

# Bygg appen
build:
	@echo "🔨 Bygger KLARY app..."
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -destination $(DESTINATION) build

# Installera appen på simulatorn
install:
	@echo "📱 Installerar appen på simulatorn..."
	xcrun simctl install $(SIMULATOR_ID) $(BUILD_PATH)

# Starta appen på simulatorn
launch:
	@echo "🚀 Startar appen..."
	xcrun simctl launch $(SIMULATOR_ID) $(BUNDLE_ID)

# Bygg, installera och starta appen (allt i ett)
run: build install launch
	@echo "✅ Appen är nu igång på simulatorn!"

# Rensa build cache
clean:
	@echo "🧹 Rensar build cache..."
	xcodebuild clean -project $(PROJECT) -scheme $(SCHEME)
	rm -rf /Users/wifa/Library/Developer/Xcode/DerivedData/klary-app-*

# Visa hjälp
help:
	@echo "KLARY App Makefile"
	@echo ""
	@echo "Tillgängliga kommandon:"
	@echo "  make build   - Bygg appen"
	@echo "  make install - Installera appen på simulatorn"
	@echo "  make launch  - Starta appen på simulatorn"
	@echo "  make run     - Bygg, installera och starta appen (rekommenderat)"
	@echo "  make clean   - Rensa build cache"
	@echo "  make help    - Visa denna hjälp"
	@echo ""
	@echo "Exempel:"
	@echo "  make run     # Bygg och starta appen"
	@echo "  make build   # Bara bygg appen"
