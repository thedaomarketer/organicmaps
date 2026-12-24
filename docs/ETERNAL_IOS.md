# Eternal Maps for iPhone

Eternal Maps is a privacy-first fork of Organic Maps. It is built on GitHub and installed through
TestFlight, so no Mac is needed.

## One-time setup

1. **App ID.** At <https://developer.apple.com/account/resources/identifiers/list> add an App ID
   (type App) with the explicit bundle ID `com.thedaomarketer.eternal`. No capabilities are needed.
2. **App record.** At <https://appstoreconnect.apple.com/apps> add a new iOS app with that bundle ID.
   App names are unique across the App Store: if "Eternal Maps" is taken, choose a variation.
   The name under the icon on the phone stays "Eternal Maps".
3. **API key.** In App Store Connect open Users and Access > Integrations > App Store Connect API and
   create a **team key** with the **Admin** role, which cloud signing needs. The `.p8` file can be
   downloaded only once. Never commit it or paste it into a chat.
4. **Secrets.** In the GitHub repository open Settings > Secrets and variables > Actions and add:

   | Secret | Value |
   |---|---|
   | `APPLE_TEAM_ID` | Team ID from <https://developer.apple.com/account>, Membership details |
   | `ASC_KEY_ID` | Key ID of the API key |
   | `ASC_ISSUER_ID` | Issuer ID shown above the list of keys |
   | `ASC_KEY_P8` | The whole text of the `.p8` file, including the BEGIN and END lines |

5. **Actions.** Open the repository's Actions tab and enable workflows.

## Get a build on the phone

1. Actions > iOS Beta > Run workflow, and select the branch to build.
   If a job is never picked up, GitHub is short of Apple silicon machines: run it again with the
   `macos-26-intel` machine type.
2. When Apple finishes processing the build, add yourself as an internal tester in App Store Connect
   under TestFlight.
3. Install the TestFlight app on the iPhone, accept the invitation and install Eternal Maps.

## Differences from Organic Maps

- Name, icon and bundle ID. Localized texts are renamed at build time by
  `iphone/branding/apply_strings.sh`; icon sources are in `iphone/branding/`.
- iCloud sync is hidden and CarPlay is inactive: both need Apple capabilities for this bundle ID, and
  CarPlay also needs Apple's approval.
- No donation prompts, because they collect for Organic Maps.
- `omaps.app` links are not opened by the app, because that domain belongs to Organic Maps.

## Before a public App Store release

- Host map files and set `METASERVER_URL` and `DEFAULT_URLS_JSON` in `private.h`. Downloads currently
  use Organic Maps' servers, which is not appropriate for a public app without their agreement.
- Register an OpenStreetMap OAuth application and replace the `OSM_OAUTH2_*` values in `private.h`.
- Publish a privacy policy and terms. The About screen still links to those of Organic Maps.
- Set `AppConstants.contactEmail`, which receives bug reports.

## Roadmap

1. This build, installed through TestFlight.
2. Satellite imagery with a one-tap switch. Settings > Satellite Imagery already accepts a tile URL.
3. Live traffic from a licensed provider, downloaded by area so that no exact position or route is sent.
4. Anonymous road reports that expire on their own.
