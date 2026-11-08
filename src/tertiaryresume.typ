// tertiaryresume.typ — Arcade Wise

#let ink = rgb("#0a0a0a")
#let ink-muted = rgb("#666666")
#let rule-color = rgb("#e2e2e2")

#let edition = datetime.today().display("[year]-[month]-[day]")

#set page(
  paper: "us-letter",
  margin: (x: 0.85in, top: 0.7in, bottom: 0.75in),
  // footer: context [
  //  #set text(font: "DejaVu Sans Mono", size: 7.5pt, fill: ink-muted)
  //  last edit #edition - latest: #link("https://arcades.agency/media/Arcade.pdf")[arcades.agency]
  //],
)

#set text(font: "Liberation Sans", size: 10pt, fill: ink)
#set par(leading: 0.52em, spacing: 0.7em)
#show link: underline

// h2: uppercase, spaced, sits on a rule. Case does the work, not weight.
#let section(title) = {
  v(1.1em)
  line(length: 100%, stroke: 0.5pt + rule-color)
  v(-0.35em)
  text(size: 9pt, tracking: 0.12em, weight: "regular", upper(title))
  v(0.35em)
}

// One entry: role/org left, dates right in muted mono.
#let entry(role, org, dates, body) = {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    [#role #text(fill: ink-muted)[— #org]],
    text(font: "DejaVu Sans Mono", size: 8.5pt, fill: ink-muted, dates),
  )
  v(-0.1em)
  block(inset: (left: 1em), stroke: (left: 0.5pt + rule-color), body)
  v(0.55em)
}

#set list(marker: text(fill: ink-muted)[·], indent: 0em, body-indent: 0.5em)

// ---------------------------------------------------------------- header

#text(size: 17pt, weight: "regular")[Raleigh Wise] #h(0.4em) #text(size: 9pt, fill: ink-muted)[(they/them)]

// #v(0.1em)
// I design programs that get teenagers to ship real software, and I build the infrastructure that runs them.

#v(0.2em)
#text(font: "DejaVu Sans Mono", size: 8.5pt, fill: ink-muted)[
  Roswell, GA -
  #link("mailto:raleigh.b.wise@gmail.com")[raleigh.b.wise\@gmail.com] \
  #link("https://www.linkedin.com/in/arcade-wise")[linkedin.com/in/arcade-wise]
]

// ---------------------------------------------------------------- summary

#v(0.6em)
Reliable, friendly, and quick to learn! I've spent the last few years helping people
(teenagers, students, faculty, and teammates), and I'm looking for
customer-facing work where I can do the same. Fluent in English, French, and German.

// ---------------------------------------------------------------- experience

#section[Experience]

#entry[Gap Year Fellow][Hack Club][Jun 2026 to Sep 2026 - Burlington, VT][
  - Ran programs for teenagers around the world: answered questions, welcomed newcomers,
    and kept participants motivated from end to end.
  - Organized rewards and prizes for participants and kept a many-step program running on schedule.
  - Wrote clear instructions and announcements for a large, mixed-experience audience.
  - Managed shipping and recieving of over 500 individual packages, with at least 40 SKUs.
]

#entry[Systems Administrator][Cornell College CS Department][Oct 2025 to May 2026 - Mount Vernon, IA][
  - First point of contact for faculty and students with computer and account problems;
    set up new accounts and fixed issues quickly and patiently.
  - Wrote step-by-step procedures so that anyone taking over the job could follow them.
  - Kept the department's systems running and tracked equipment and services.
]

#entry[Freelance Contractor][Vivoh][Nov 2023 to May 2025 - remote][
  - Worked independently on a remote team for 18 months, managing my own time and
    deadlines and communicating regularly with coworkers.
]

#entry[Volunteer][Folk Computer][ongoing][
  - Contribute to an open-source community project, working with a distributed group of volunteers.
]

// ---------------------------------------------------------------- education & skills

#section[Education]

#entry[Cornell College][BA, Computer Science & German Studies][2025 to 2029 (on leave)][
  On leave 2026–27 for the Hack Club fellowship.
]

#section[Skills]

#block(inset: (left: 1em), stroke: (left: 0.5pt + rule-color))[
  *Customer service* — patient troubleshooting, explaining things clearly, de-escalating frustration,
  following up until the problem is solved

  *Operations* — documentation, organization, tracking supplies and orders, meeting deadlines

  *Technology* — quick to learn new systems and software; comfortable with computers, phones, and troubleshooting

  *Languages* — English (native), French and German (fluent), Spanish (basic)
]
