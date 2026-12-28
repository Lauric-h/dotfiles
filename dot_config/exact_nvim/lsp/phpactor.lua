return {
  init_options = {
    -- Réduit fortement la latence des diagnostics Phpactor (défaut : 1000 ms)
    ["language_server.diagnostic_sleep_time"] = 100,

    -- Support Symfony (résolution des services/conteneur depuis var/cache)
    ["symfony.enabled"] = true,

    -- Délégué à nvim-lint (PHPStan projet) et conform.nvim (PHP-CS-Fixer)
    ["language_server_phpstan.enabled"] = false,
    ["language_server_psalm.enabled"] = false,
    ["language_server_php_cs_fixer.enabled"] = false,
    ["php_code_sniffer.enabled"] = false,

    -- Évite d'indexer les tests de vendor/, les caches compilés et node_modules
    ["indexer.exclude_patterns"] = {
      "/vendor/**/Tests/**/*",
      "/vendor/**/tests/**/*",
      "/var/cache/**/*",
      "/var/log/**/*",
      "/node_modules/**/*",
    },
  },
}
