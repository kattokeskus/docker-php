variable "PHP_VERSION" {
    # renovate: datasource=docker depName=docker.io/library/php versioning=semver
    default = "8.6.0"
}

# The default official PHP 8.6 images (cli, fpm, apache) are ZTS. NTS is the
# CLI-only php:<version>-nts-<variant> variant, so there is no NTS php-fpm.
variable "PHP_DEFAULT_THREAD_SAFETY" {
    default = "zts"
}

# Comma-separated extensions that are not built for PHP 8.6.
# No stable release of these supports PHP 8.6 yet. Renovate marks their update
# pull requests: remove an extension here and from that rule in
# .github/renovate.json5 once a release builds on PHP 8.6.
variable "EXCLUDED_EXTENSIONS" {
    default = "apcu,imagick,redis,spx,xdebug"
}
