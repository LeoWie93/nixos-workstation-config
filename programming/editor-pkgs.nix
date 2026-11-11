{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    #lsp
    clang-tools
    docker-language-server
    helm-ls
    lua-language-server
    nixd
    typescript-language-server
    tinymist
    vscode-langservers-extracted
    zuban # python lsp

    #misc
    luarocks
    luaPackages.tree-sitter-cli
    nixfmt
    yaml-language-server
  ];
}
