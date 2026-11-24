{
  flake.modules.homeManager.librewolf =
    { lib, pkgs, ... }:
    let
      # check about:config, show all, show only modified
      profileSettings = {
        "identity.fxaccounts.enabled" = true;

        "browser.bookmarks.restore_default_bookmarks" = false;
        "browser.bookmarks.showMobileBookmarks" = false;
        "browser.contentblocking.category" = "strict";

        "webgl.disabled" = false;
        "privacy.resistFingerprinting" = false;
        "privacy.clearOnShutdown.history" = false;
        "privacy.clearOnShutdown.cookies" = false;
        "librewolf.webgl.prompt" = true;

        "browser.urlbar.trimURLs" = false;

        "signon.rememberSignons" = true;

        "browser.nova.enabled" = false;
        "browser.toolbars.bookmarks.visibility" = "newtab";
        "browser.newtabpage.enabled" = false;
        "browser.profiles.enabled" = false;

        "full-screen-api.warning.timeout" = "0"; # this is not applied
        "full-screen-api.transition-duration.enter" = "0";
        "full-screen-api.transition-duration.leave" = "0";
        "sidebar.verticalTabs" = true;
        "sidebar.verticalTabs.dragToPinPromo.dismissed" = true;
        "sidebar.main.tools" = "history,syncedtabs,bookmarks";

        "browser.download.useDownloadDir" = false;
      };
    in
    {
      programs.librewolf = {
        enable = true;
        configPath = ".config/librewolf/librewolf";

        # Converted from windows: C:\Program Files\LibreWolf\distribution\policies.json
        policies = {
          PictureInPicture = {
            Enabled = false;
            Locked = true;
          };
          AIControls = {
            Translations.Value = "available";
            PDFAltText.Value = "blocked";
            SmartTabGroups.Value = "blocked";
            LinkPreviewKeyPoints.Value = "blocked";
            SidebarChatbot.Value = "blocked";
            SmartWindow.Value = "blocked";
            SpeechRecognition.Value = "blocked";
          };
          AppUpdateURL = "https://localhost";
          ContentAnalysis = {
            Enabled = false;
            InterceptionPoints = {
              Clipboard.Enabled = false;
              ClipboardCopy.Enabled = false;
              Download.Enabled = false;
              DragAndDrop.Enabled = false;
              FileUpload.Enabled = false;
              Print.Enabled = false;
            };
          };
          DisableAppUpdate = true;
          DisableDefaultBrowserAgent = true;
          DisableFeedbackCommands = true;
          DisableFirefoxStudies = true;
          DisableRemoteImprovements = true;
          DisableSetDesktopBackground = false;
          DisableTelemetry = true;
          DontCheckDefaultBrowser = true;
          EncryptedMediaExtensions = {
            Enabled = false;
          };
          FirefoxHome = {
            Weather = false;
            TopSites = false;
            SponsoredTopSites = false;
            Highlights = false;
            Stories = false;
            SponsoredStories = false;
          };
          FirefoxSuggest = {
            WebSuggestions = false;
            SponsoredSuggestions = false;
            ImproveSuggest = false;
          };
          UserMessaging = {
            UrlbarInterventions = false;
            SkipOnboarding = true;
            MoreFromMozilla = false;
            FirefoxLabs = false;
          };
          HttpsOnlyMode = "enabled";
          NoDefaultBookmarks = true;
          OverridePostUpdatePage = "";
          OverrideFirstRunPage = "";
          SkipTermsOfUse = true;
          PasswordManagerEnabled = false;
          OfferToSaveLogins = true;
          DisableFormHistory = false;
          ExtensionSettings = {
            "uBlock0@raymondhill.net" = {
              install_url = "https://addons.mozilla.org/firefox/downloads/latest/uBlock0@raymondhill.net/latest.xpi";
              installation_mode = "normal_installed";
              private_browsing = true;
            };
          };
          "3rdparty".Extensions = {
            "uBlock0@raymondhill.net".adminSettings = {
              userSettings = rec {
                uiTheme = "dark";
                cloudStorageEnabled = lib.mkForce false;
              };

              selectedFilterLists = [
                "user-filters"
                "ublock-filters"
                "ublock-badware"
                "ublock-privacy"
                "ublock-quick-fixes"
                "ublock-abuse"
                "ublock-unbreak"
                "easylist"
                "easyprivacy"
                "LegitimateURLShortener"
                "urlhaus-1"
                "curben-phishing"
                "plowe-0"

                "adguard-generic"
                "adguard-annoyance"
                "adguard-social"
                "adguard-spyware-url"
              ];
            };
          };
        };

        profiles.default = {
          id = 0;
          settings = profileSettings;
        };
      };
    };
}
