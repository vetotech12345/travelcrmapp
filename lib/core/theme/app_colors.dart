import 'package:flutter/widgets.dart';

/// Every colour in the app. Nothing outside this file may declare a `Color`.
///
/// The brand, the greys and the surfaces match the React web app
/// (`frontend1/src/index.css`), so the two clients read as one product. There,
/// every `blue-*` class renders as the Ocean Teal scale and `slate-*` /
/// `gray-*` render as neutral greys; the comments below name the React step
/// each value comes from.
///
/// The status pairs (success, warn, danger, purple, teal, amber), the note and
/// chat fills and the avatar palette are still the HTML prototype's values.
abstract final class AppColors {
  // ── Brand: Ocean Teal ──────────────────────────────────────────────────
  /// React `blue-600` — primary buttons, links, active tabs.
  static const primary = Color(0xFF0F766E);

  /// React `blue-700` — hover / pressed primary.
  static const primaryDark = Color(0xFF115E59);

  /// React `blue-800` — end of the brand gradient.
  static const primaryDeep = Color(0xFF134E4A);

  /// React `blue-50` — the lightest brand wash.
  static const primaryTint = Color(0xFFEFFAF8);

  // ── Text ───────────────────────────────────────────────────────────────
  /// Titles — React `slate-800` (`#2b2b2b`, the page-title colour).
  static const ink = Color(0xFF2B2B2B);

  /// Paragraph text — React `slate-700`.
  static const body = Color(0xFF4A4A4A);

  /// Second lines and captions — React `slate-600`.
  static const muted = Color(0xFF646464);

  /// Field labels and hints — React `slate-500` (`#8a8a8a`, its label grey).
  static const faint = Color(0xFF8A8A8A);

  static const onPrimary = Color(0xFFFFFFFF);

  // ── Surfaces ───────────────────────────────────────────────────────────
  static const surface = Color(0xFFFFFFFF);

  /// Page background — React's `<main>` (`#f8f8f8`).
  static const canvas = Color(0xFFF8F8F8);

  /// Divider between rows — React table rows (`#f2f2f2`).
  static const line = Color(0xFFF2F2F2);

  /// Card and field border — React `slate-200` (`#ececec`).
  static const border = Color(0xFFECECEC);

  /// The page behind the device frame in the prototype. Used only by the
  /// optional web shell, never inside the app itself.
  static const stage = Color(0xFFECECEC);

  /// Second stop of the dark gradient ([ink] → this) — the quotation
  /// letterhead and the Payments summary card. React `slate-900`.
  static const inkSoft = Color(0xFF1F1F1F);

  // ── Faint row tints ────────────────────────────────────────────────────
  // The spec washes rows and nested panels with tints a shade off white. They
  // read as "almost white" but they are what keeps a long list from looking
  // flat, so each one is a token rather than an opacity guess.

  /// Unread row in the inbox and notifications — React `blue-50` washed to
  /// about a third.
  static const tintUnread = Color(0xFFFAFDFD);

  /// Pressed / selected row — React's table-row hover (`#f8f8f8`).
  static const tintRow = Color(0xFFF8F8F8);

  /// Panel nested inside a card (login gradient's lower stop, drawer hover) —
  /// React `slate-100`.
  static const tintPanel = Color(0xFFF4F4F5);

  /// Nested list row inside a card — ops services, booking documents. React
  /// `slate-50`.
  static const tintNested = Color(0xFFFAFAFA);

  /// Neutral inset block — traveller counts, notes.
  static const tintInset = Color(0xFFF8F8F8);

  // ── Structure ──────────────────────────────────────────────────────────
  /// Border of a selected chip and the ring around the header avatar — React
  /// `blue-200`.
  static const borderActive = Color(0xFFADE3DA);

  /// Border a card takes when it is pressed — React's `hover:border-blue-300`.
  static const borderHover = Color(0xFF7DCEC2);

  /// Dashed placeholder border — "add day", "add note". React `slate-300`.
  static const borderDashed = Color(0xFFD9D9D9);

  /// Skeleton block while a list loads — React `slate-200`.
  static const skeleton = Color(0xFFECECEC);

  /// Track behind a progress bar — React `slate-200`.
  static const track = Color(0xFFECECEC);

  /// Disabled chevron / drag handle — React `slate-300`.
  static const disabled = Color(0xFFD9D9D9);

  // ── Semantic pairs (foreground, background) ────────────────────────────
  static const success = Color(0xFF059669);
  static const successBg = Color(0xFFECFDF5);

  static const warn = Color(0xFFD97706);
  static const warnBg = Color(0xFFFFF7ED);

  static const danger = Color(0xFFDC2626);
  static const dangerBg = Color(0xFFFEF2F2);

  static const purple = Color(0xFF7C3AED);
  static const purpleBg = Color(0xFFF5F3FF);

  /// Neutral chip — React `slate-600` on `slate-100`.
  static const slate = Color(0xFF646464);
  static const slateBg = Color(0xFFF4F4F5);

  /// Teal — prototype `STAGE.Qualified`.
  static const teal = Color(0xFF0E7490);
  static const tealBg = Color(0xFFECFEFF);

  /// Amber — prototype `STAGE.Negotiation`.
  static const amber = Color(0xFFB45309);
  static const amberBg = Color(0xFFFEF3C7);

  /// Brand fill one step deeper than [primaryTint] — React `blue-100`. The
  /// name is left over from the old blue brand; the value is teal.
  static const blueTint = Color(0xFFD5F2ED);

  // ── Deeper semantic fills ──────────────────────────────────────────────
  // The pairs above are the everyday chip colours. These are the stronger
  // fills the spec reaches for when something needs to be read as an alert or
  // a quoted message rather than a label.

  /// Amber note block — the lead's yellow Notes card.
  static const noteBg = Color(0xFFFFFBEB);
  static const noteBorder = Color(0xFFFDE68A);
  static const noteInk = Color(0xFF78350F);

  /// Critical operations banner.
  static const criticalBorder = Color(0xFFFECACA);
  static const criticalTint = Color(0xFFFEE2E2);
  static const criticalInk = Color(0xFF991B1B);

  /// The customer's own words, quoted back — booking detail, chat summary.
  static const quoteBg = Color(0xFFF0FDF4);
  static const quoteBorder = Color(0xFFBBF7D0);
  static const quoteInk = Color(0xFF166534);

  // ── On a dark surface ──────────────────────────────────────────────────
  // Figures printed on [ink] / [inkSoft]. The everyday [success] and [danger]
  // do not survive that background, so the spec brightens them.
  /// React `slate-400`.
  static const onDarkMuted = Color(0xFFA6A6A6);
  static const onDarkPositive = Color(0xFF86EFAC);
  static const onDarkNegative = Color(0xFFFCA5A5);
  static const onDarkWarning = Color(0xFFFCD34D);

  /// React `blue-400`.
  static const onDarkLink = Color(0xFF45B2A3);

  /// Hairline between rows printed on a dark card — spec
  /// `rgba(255,255,255,.2)`.
  static const onDarkLine = Color(0x33FFFFFF);

  /// Fill of an inset panel on a dark card — spec `rgba(255,255,255,.16)`.
  static const onDarkPanel = Color(0x29FFFFFF);

  // ── WhatsApp thread ────────────────────────────────────────────────────
  // The chat is drawn as WhatsApp itself draws it, because that is what the
  // agent is looking at on the other phone.
  static const chatCanvas = Color(0xFFEDEAE4);
  static const chatOutbound = Color(0xFFD9FDD3);
  static const chatMeta = Color(0xFF8A9099);
  static const chatTick = Color(0xFF34B7F1);
  static const chatDivider = Color(0xFF7A756C);

  // ── Avatar palette (prototype `AV`) ────────────────────────────────────
  /// Deterministic avatar colours: index by `name.hashCode % length`.
  static const avatarBackgrounds = <Color>[
    Color(0xFFDBEAFE),
    Color(0xFFDCFCE7),
    Color(0xFFFEF3C7),
    Color(0xFFEDE9FE),
    Color(0xFFFFE4E6),
    Color(0xFFCFFAFE),
  ];

  static const avatarForegrounds = <Color>[
    Color(0xFF1D4ED8),
    Color(0xFF047857),
    Color(0xFFB45309),
    Color(0xFF6D28D9),
    Color(0xFFBE123C),
    Color(0xFF0E7490),
  ];

  /// Stable avatar colour pair for a person's name.
  static (Color background, Color foreground) avatarFor(String seed) {
    final i = seed.isEmpty ? 0 : seed.codeUnits.fold(0, (a, b) => a + b) % avatarBackgrounds.length;
    return (avatarBackgrounds[i], avatarForegrounds[i]);
  }
}
