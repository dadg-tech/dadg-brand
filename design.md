# A common interface for DADG utilities

## Which problem are we solving?

| Problem | Sign |
|---|---|
| Product identity | People confuse Handy and ShotSnap in the Dock. |
| Design system | Moving between apps means relearning what is clickable, what succeeded and what will open a sheet. |
| Visual theme | The controls already behave alike, but a change in appearance makes one app feel unfamiliar. |

Start with the design system. The B portrait already gives the icons a shared identity. A yellow Check-in tile paired with a blue primary action is a useful test. If yellow also means warning, the tile needs a separate job from the state color.

## Vocabulary in order of impact

| Concept and meaning | How it fits DADG | What to ask an agent to do |
|---|---|---|
| 1. [Color roles](https://carbondesignsystem.com/elements/color/overview/) assign a color to a job. | A shared action is easier to find across apps. | Separate the app tile, primary action, focus and feedback. |
| 2. [Design tokens](https://atlassian.design/foundations/tokens/) give repeatable decisions a stable name and value. | A button can use the same named color in Swift and the web. | Map the shared tokens to native colors and CSS. |
| 3. [Themes](https://carbondesignsystem.com/elements/themes/overview/) supply different values for the same roles. | Dark mode needs its own surfaces and action text. | Check both themes with the same three actions. |
| 4. [Semantic color](https://spectrum.adobe.com/page/color-system/) signals meaning such as danger or completion. | A pink Poster tile says nothing about a failed post. | Pair each status with a label and glyph. |
| 5. [Contrast ratio](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html) compares relative luminance. | White labels disappear on pastel tiles. | Check ordinary text at 4.5:1 or better on each real background. |
| 6. [Elevation](https://atlassian.design/foundations/elevation/) uses surface and shadow to signal depth. | Effects should distinguish a floating toolbar from the document. | Start flat, lift popovers and give sheets an opaque fallback. |
| 7. [Layering](https://carbondesignsystem.com/elements/color/overview/) defines how surface colors change when one panel sits on another. | A dark panel can disappear against a dark page. | Check a sheet above a list without shadows. |
| 8. [Productive motion](https://carbondesignsystem.com/elements/motion/overview/) gives quick feedback during repeated work. | Copying and saving should feel immediate. | Try 100 ms on press and 160 ms on state change. |
| 9. [Expressive motion](https://carbondesignsystem.com/elements/motion/overview/) draws attention to an occasional important event. | First successful capture can have personality. | Try one short reveal and keep repeated captures quiet. |
| 10. [Reduced motion](https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion) honors a device preference for less movement. | The same action must remain clear without animation. | Remove movement and keep the text confirmation. |

## Lessons from adjacent fields

- **Wayfinding.** A route has a color and a name. Keep the product color paired with its silhouette. A route color is permanent while an app can enter a temporary error state. Give that state a separate semantic role and [another visible cue](https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html).
- **Sound mixing.** Background and foreground compete for attention. Let a rare success be expressive and frequent actions quiet. Unlike a soundtrack, a utility has no fixed sequence. Actions can overlap and must remain interruptible.

## Shared defaults

Use the same ink, a 4-point spacing grid, platform system type, tabular figures for metrics and a 44-point touch target. Keep app-specific artwork in identity areas. Use blue primary actions and pair them with the on-action text token. Preserve the Check-in cockpit and existing native behaviors. Test glass only on floating chrome against busy content, with opaque alternatives for reduced transparency. Keep document areas flat. Reserve the pig for the icon, welcome and empty states.

For each integration, check keyboard focus, disabled, pending, success and destructive states. Try long localized labels and large type. Compare actual repeated tasks with motion disabled. A simulation cannot establish whether the style works in production.

## Implementation brief

Style Handy, ShotSnap and Check-in using one set of semantic tokens mapped to light and dark themes. Keep a distinct tile and prop for each app. Use the common action color and keep product colors for identity. Use elevation for floating controls and short, interruptible feedback. Verify contrast, keyboard focus, reduced motion and opaque fallbacks when adapting another product.
