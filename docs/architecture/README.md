# Architecture diagrams

`tclient.c4` is a [LikeC4](https://likec4.dev) model of tclient. Its views are exported to PNGs in `docs/diagrams/`, which the project page on folio.brianlusina.com shows through `.portfolio.md`:

| View | File | Shows |
| --- | --- | --- |
| `index` | `docs/diagrams/index.png` | System context: the user, the `.torrent` file, the tracker, peers and the downloaded file. Also the page's cover. |
| `components` | `docs/diagrams/components.png` | The packages under `cmd`, `internal` and `pkg` |
| `download` | `docs/diagrams/download.png` | A download, from the tracker announce to the file being written |

## Changing a diagram

1. Edit `tclient.c4`. `npx likec4@1.62.0 start docs/architecture` previews it in the browser.
2. Run `make diagrams`. It validates the model, re-exports the PNGs and records a hash of the sources in `docs/diagrams/SOURCES.sha256`. Exporting needs Chromium; if Playwright can't find it, run `npx playwright install chromium` first.
3. Look at the PNGs. A view wider than about 2,500 px is unreadable on the project page, which is 1,200 px wide: use `autoLayout TopBottom` or `LeftRight`, or split the view.
4. Commit `tclient.c4` and everything in `docs/diagrams/`.

The Diagrams workflow runs `make diagrams-check` on pull requests and fails when the model is invalid or changed since the PNGs were exported.

## Updating the project page

`.portfolio.md` at the repository root is the project's page on folio.brianlusina.com. Update it in the same pull request as a change that makes it untrue, such as magnet links, UDP trackers, multi-file torrents or seeding being added, and set `lastReviewed` to the day you checked the whole page. The Portfolio workflow fails once `lastReviewed` is more than 6 months old. The site reads the file from `main`, and a push to `main` that changes it refreshes the page.
