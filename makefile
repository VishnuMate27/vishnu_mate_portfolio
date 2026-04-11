.PHONY: build copy-files copy-deployables stage deploy clean

# builds the Flutter web app in release mode
build:
	flutter clean
	flutter pub get
	flutter build web --release --base-href "/"

# copies required static files into the build output
copy-files:
	xcopy /E /I /Y web\files build\web\files

# copies build to deploy folder and pushes changes to Git
copy-deployables:
	xcopy /E /I /Y build\web D:\Projects\Learning\Flutter\deployed_portfolio
	cd D:\Projects\Learning\Flutter\deployed_portfolio && git add .
	@cmd /v:on /c "cd D:\Projects\Learning\Flutter\deployed_portfolio && set /p COMMIT_MSG=Enter commit message: & if \"!COMMIT_MSG!\"==\"\" (echo Commit message cannot be empty. & exit /b 1) else (git commit -m \"!COMMIT_MSG!\")"
	@cmd /v:on /c "cd D:\Projects\Learning\Flutter\deployed_portfolio && set /p PUSH_MSG=Enter branch to push to (e.g. main): & if \"!PUSH_MSG!\"==\"\" (git push origin main) else (git push origin !PUSH_MSG!)"

# runs the built app locally for testing
stage: build copy-files
	cmd /c echo Staging at http://localhost:8080
	cd build\web && python -m http.server 8080

# confirms and triggers production deployment
deploy:
	@cmd /v:on /c "set /p CONFIRM=Are you sure you want to deploy to production? (Yes/No): & if /i \"!CONFIRM!\"==\"Yes\" (exit /b 0) else (echo Deployment cancelled. & exit /b 1)" && $(MAKE) _do_deploy || exit 0

_do_deploy: build copy-files copy-deployables
	cmd /c echo Done! Successfully deployed to production.

# removes all Flutter build artifacts
clean:
	flutter clean