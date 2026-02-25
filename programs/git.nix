{
  programs.git = {
    enable = true;
    settings.user = {
      name = "fjtluz";
      email = "fjtluz@proton.me";
    };
    ignores = [
      "*/node_modules/"
      "*/package-lock.json"
    ];
  };
}
