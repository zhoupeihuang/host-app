echo "Starting to push all repositories to GitHub..."

# Push app-user
echo "-----------------------------------"
echo "Pushing app-user..."
cd src/sub-apps/app-user
# Ensure we are on master branch
git checkout master
git push -u origin master
cd ../../../

# Push app-order
echo "-----------------------------------"
echo "Pushing app-order..."
cd src/sub-apps/app-order
git checkout master
git push -u origin master
cd ../../../

# Push app-product
echo "-----------------------------------"
echo "Pushing app-product..."
cd src/sub-apps/app-product
git checkout master
git push -u origin master
cd ../../../

# Push host-app
echo "-----------------------------------"
echo "Pushing host-app..."
# Add changes to .gitmodules first
git add .gitmodules
git commit -m "chore: update submodule urls to github"
git push -u origin master

echo "-----------------------------------"
echo "All done! Your project is now hosted on GitHub."
