#!/usr/bin/env sh
set -eu

test -f _layouts/default.html
test -f _includes/product-card.html
test -f _products/rainy-skies.md
test -f _products/we-feast.md
test -f _posts/2026-07-10-welcome-to-appealing-apps.md
test -f blog/index.html
test -f assets/css/style.scss
test -f assets/images/apps/README.md
test -f assets/images/apps/rainy-skies.png
test -f assets/images/apps/we-feast.png
rg -q 'collections:' _config.yml
rg -q 'site.products' index.md
rg -q 'site.posts' index.md
rg -q 'Blog' _layouts/default.html
rg -q 'rainyskies.app' _products/rainy-skies.md
rg -q 'wefeast.app' _products/we-feast.md
rg -q '@media' assets/css/style.scss
rg -q 'One person' index.md
rg -q 'independent developer' index.md
rg -q 'icon_path' _products/rainy-skies.md
rg -q 'icon_path' _products/we-feast.md
rg -q 'onerror=' _includes/product-card.html
jekyll build >/dev/null
rg -q 'href="https://rainyskies.app"' _site/index.html
rg -q 'href="https://wefeast.app"' _site/index.html
