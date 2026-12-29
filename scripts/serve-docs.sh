#!/usr/bin/env bash
# Preview the documentation site (docs/) on your own machine before committing.
#
# Usage: serve-docs.sh [build]
#   (no argument)  serve the site at http://127.0.0.1:4000/thea1200-stick/ and
#                  rebuild it when a file changes
#   build          build the site once into docs/_site and exit (a quick check
#                  that every page builds)
#
# Needs Ruby 3 and Bundler. The first run installs the gems into
# docs/vendor/bundle, so nothing is added to the system Ruby. The theme is
# fetched from GitHub, so the first build needs a network connection.
set -eu

here=$(cd "$(dirname "$0")/.." && pwd)
mode=${1:-serve}

# Succeed when the Ruby on the path is version 3 or newer.
ruby_is_modern() {
    ruby -e 'exit(RUBY_VERSION.to_i >= 3 ? 0 : 1)' 2>/dev/null
}

# Switch to a Ruby 3 with chruby when the current one is too old.
use_modern_ruby() {
    ruby_is_modern && return 0
    for script in /opt/homebrew/share/chruby/chruby.sh /usr/local/share/chruby/chruby.sh; do
        if [ -f "$script" ]; then
            # chruby is written for shells without "set -u".
            set +u
            # shellcheck disable=SC1090
            . "$script"
            chruby 3 2>/dev/null
            set -u
            ruby_is_modern && return 0
        fi
    done
    echo "Ruby 3 or newer is needed (found: $(ruby -v 2>&1 | head -1))" >&2
    exit 1
}

# Install the gems once, into docs/vendor/bundle.
install_gems() {
    bundle config set --local path vendor/bundle >/dev/null
    bundle check >/dev/null 2>&1 || bundle install
}

use_modern_ruby
cd "$here/docs"
install_gems
case "$mode" in
    build) bundle exec jekyll build ;;
    serve) bundle exec jekyll serve --livereload --host 127.0.0.1 ;;
    *) echo "usage: serve-docs.sh [build]" >&2; exit 1 ;;
esac
