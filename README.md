# 🌍 Top Job & Recruitment Agencies — by Country

A single, self-contained **static HTML page** that lists leading recruitment / staffing agencies across the GCC, the Americas, Europe and Oceania — plus the **most-used local job-search platforms** in each country.

No build step, no dependencies, no server. Just open the file in a browser.

> Made with ❤️ by **[Muhammad Waqar](https://www.linkedin.com/in/muhammad-waqar-dev/)**

---

## ✨ Features

- **Country tabs grouped by region** — GCC, Americas, Europe, Oceania.
- **Per-country agency table** with:
  - Agency name + specialization
  - Location (city / state)
  - Website link
  - Social links — **LinkedIn, Xing, Indeed, Instagram** only
  - Contact email (where publicly available)
- **Popular local job-search platforms** panel per country, with the **#1 platform highlighted (★)** — e.g. Bayt in the Gulf, StepStone/Xing in Germany, SEEK in Australia, IrishJobs in Ireland.
- **Live search** — filter the active country's table by agency name, city, or specialization.
- **Agency counters** on every tab and a stats bar (countries / agencies / regions / last updated).
- Fully **responsive** and works offline.

---

## 🗺️ Coverage

| Region | Countries |
|---|---|
| **GCC (Gulf)** | 🇦🇪 UAE · 🇸🇦 Saudi Arabia · 🇶🇦 Qatar · 🇰🇼 Kuwait |
| **Americas** | 🇺🇸 USA · 🇨🇦 Canada |
| **Europe** | 🇩🇪 Germany · 🇨🇭 Switzerland · 🇳🇱 Netherlands · 🇮🇪 Ireland · 🇮🇹 Italy |
| **Oceania** | 🇦🇺 Australia |

**~156 agencies** in total, each with verified websites and LinkedIn pages.

---

## 🚀 Usage

1. Download / clone this folder.
2. Open **`index.html`** in any modern browser (Chrome, Edge, Firefox, Safari).
3. Click a **country tab**, scan the **local job platforms** panel, then browse the **agency table**. Use the **search box** to filter.

That's it — there is nothing to install.

---

## 🛠️ Customizing the data

All data lives inside `index.html` in two plain JavaScript objects near the bottom `<script>`:

- **`DATA`** — agencies per country. Each agency supports these fields:

  ```js
  {
    name:  "Agency Name",
    web:   "https://agency.com/",      // website
    city:  "Dubai",                    // location
    spec:  "IT & Tech",                // specialization (shown as a chip)
    li:    "https://linkedin.com/...", // LinkedIn (optional)
    in:    "https://indeed.com/...",   // Indeed   (optional)
    xg:    "https://xing.com/...",     // Xing     (optional)
    other: "https://instagram.com/..", // Instagram only (others are ignored)
    email: "contact@agency.com"        // optional; shows "—" if omitted
  }
  ```

  > Only **LinkedIn, Xing, Indeed, and Instagram** are rendered. Facebook / X / Glassdoor / Seek URLs are intentionally not displayed.

- **`PLATFORMS`** — the local job boards per country. Mark the most popular one with `top:true`:

  ```js
  "Germany": [
    {name:"StepStone", url:"https://www.stepstone.de", top:true},
    {name:"Xing",      url:"https://www.xing.com"},
    ...
  ]
  ```

To add a new country, add an entry to both `DATA` and `PLATFORMS` and (optionally) add its `region` to `REGION_ORDER`.

---

## ⚠️ Data notes & disclaimer

- Agencies, websites and social profiles were researched and verified against public sources.
- Some global firms (Hays, Michael Page, Robert Half, etc.) share a **single worldwide LinkedIn page**.
- **Contact emails are shown only where publicly published.** Many agencies route contact through a web form, so their email shows as “—” rather than a guessed address.
- The **USA** entries focus on major **national** agencies plus notable firms in key metros (NYC, Chicago, Boston, LA, Austin, SF) rather than a literal per-state list.
- This is an **informational reference compiled from public sources** — listing here is not an endorsement. Job seekers should **never pay fees** to a recruiter for placement and should verify any agency independently.

*Last updated: 2026-06-28.*

---

## 💡 Suggestions & contributions

Want another **country** added, or know a great **recruitment agency** that's missing? Suggestions are very welcome — just email me and I'll add it:

📧 **[muhammad.waqar.dev@gmail.com](mailto:muhammad.waqar.dev@gmail.com?subject=Suggestion%20for%20Job%20Agencies%20Directory)**

---

## 👤 Author

**Muhammad Waqar** — [LinkedIn](https://www.linkedin.com/in/muhammad-waqar-dev/)

The header badge ("Made with ❤️ by Muhammad Waqar") links to the same profile.
