echo "Configuring git to use the specific SSH key for this project..."

# Path to the private key we generated
KEY_PATH="$HOME/.ssh/id_ed25519_github_zhoupeihuang"

# Function to configure and push a repo
setup_and_push() {
    DIR=$1
    REPO_NAME=$2
    
    echo "-----------------------------------"
    echo "Processing $REPO_NAME in $DIR..."
    
    cd "$DIR" || exit
    
    # 1. Configure local git to use the specific SSH key
    # This avoids needing to edit ~/.ssh/config
    git config core.sshCommand "ssh -i $KEY_PATH -o IdentitiesOnly=yes"
    
    # 2. Update remote URL to SSH
    git remote set-url origin "git@github.com:zhoupeihuang/$REPO_NAME.git"
    
    # 3. Ensure we are on master and push
    git checkout master
    echo "Pushing to git@github.com:zhoupeihuang/$REPO_NAME.git..."
    git push -u origin master
    
    cd - > /dev/null
}

# 1. Setup Sub-apps first
setup_and_push "src/sub-apps/app-user" "app-user"
setup_and_push "src/sub-apps/app-order" "app-order"
setup_and_push "src/sub-apps/app-product" "app-product"

# 2. Update .gitmodules to use SSH URLs
echo "-----------------------------------"
echo "Updating .gitmodules to use SSH URLs..."
# We use sed to replace https://... with git@github.com:...
sed -i 's|https://github.com/|git@github.com:|g' .gitmodules

# 3. Setup Host App
echo "-----------------------------------"
echo "Processing host-app..."
git config core.sshCommand "ssh -i $KEY_PATH -o IdentitiesOnly=yes"
git remote set-url origin "git@github.com:zhoupeihuang/host-app.git"

# Add all changes (including new scripts and submodule updates)
git add .
git commit -m "chore: initial project setup with submodules and ssh config"

echo "Pushing host-app..."
git push -u origin master

echo "-----------------------------------"
echo "All done! Projects pushed using the key: $KEY_PATH"
