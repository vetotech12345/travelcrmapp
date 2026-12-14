import 'package:flutter/widgets.dart';

import 'app_colors.dart';

/// Type scale. Line heights and letter-spacings are read off the prototype's
/// inline `font:` shorthands; the face, the sizes and the weights follow the
/// React web app (`frontend1/src/index.css`) so the two clients match.
///
/// Two families:
///   • Poppins       — all UI text, as in the React app
///   • IBM Plex Mono — numbers, IDs, currency, dates (unchanged; React has no
///                     mono face, so there is nothing to match)
///
/// **Sizes.** Every sans size is one the React app uses — its scale is
/// 12 / 13 / 15 / 17 / 19 / 22 / 30, and it sets small text at 9–12.5px all
/// over. Sizes that fell between two of those step *down*: Poppins sets larger
/// than the old face at the same px, which is the same reason React stepped
/// its own scale down by a pixel.
///
/// **Weights.** React renders `semibold`, `bold` and `extrabold` all at 500 and
/// `black` at 600, so it reads in 400/500. Here: plain text is 400, anything
/// that was emphasised (600–800) is 500, and only the wordmark is 600.
///
/// Both are **bundled** (see `pubspec.yaml`). They are deliberately not loaded
/// through `google_fonts`: that package fetches its faces over HTTP on first
/// paint, which hangs the UI thread when the device is offline.
abstract final class AppType {
  static const sansFamily = 'Poppins';
  static const monoFamily = 'IBM Plex Mono';

  /// System stacks to fall back to if a face ever fails to resolve.
  static const _sansFallback = ['Roboto', 'sans-serif'];
  static const _monoFallback = ['Roboto Mono', 'monospace'];

  static TextStyle _sans({
    required double size,
    required FontWeight weight,
    double? height,
    double? letterSpacing,
    Color color = AppColors.ink,
  }) =>
      TextStyle(
        fontFamily: sansFamily,
        fontFamilyFallback: _sansFallback,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        color: color,
      );

  static TextStyle _mono({
    required double size,
    required FontWeight weight,
    double? height,
    double? letterSpacing,
    Color color = AppColors.ink,
  }) =>
      TextStyle(
        fontFamily: monoFamily,
        fontFamilyFallback: _monoFallback,
        fontSize: size,
        fontWeight: weight,
        height: height,
        letterSpacing: letterSpacing,
        color: color,
      );


  // ── Display & headings ─────────────────────────────────────────────────
  //
  // Every size below is a `font:` shorthand read off the spec, with the count
  // of how often it appears there. Where the spec uses a size at two weights
  // for the same job, the more frequent one wins.

  /// Login wordmark — 30px/1.15 (React `text-3xl`), tracking −0.6. The one
  /// style at 600, React's heaviest rendered weight.
  static TextStyle get display => _sans(
        size: 30,
        weight: FontWeight.w600,
        height: 1.15,
        letterSpacing: -0.6,
      );

  /// Screen title, tracking −0.4 (6 screens: Notifications, Reports, Settings,
  /// Calendar month, Prototype states, Search). React `text-lg` (17px); the
  /// spec's 18px sat between React's 17 and 19.
  static TextStyle get h1 => _sans(size: 17, weight: FontWeight.w500, height: 1.2, letterSpacing: -0.4);

  /// The greeting and record names that sit one step above [h1]. React
  /// `text-xl` (19px); the spec had 20–21px.
  static TextStyle get h1Large => _sans(size: 19, weight: FontWeight.w500, height: 1.2, letterSpacing: -0.4);

  /// App-bar and sheet title. React `text-base` (15px); the spec had 15.5–16px.
  static TextStyle get h2 => _sans(size: 15, weight: FontWeight.w500, height: 1.25, letterSpacing: -0.2);

  /// Card and section title — 12.5px, the single most common title in the
  /// whole design (44×): "Customer information", "Payment", "Stay".
  static TextStyle get h3 => _sans(size: 12.5, weight: FontWeight.w500, height: 1.3, letterSpacing: -0.1);

  /// The name at the head of a list row — 14px (lead card). Sits above [h3],
  /// below [h2].
  static TextStyle get rowTitle => _sans(size: 14, weight: FontWeight.w500, height: 1.25, letterSpacing: -0.2);

  // ── Body ───────────────────────────────────────────────────────────────

  /// 14px/1.5 — the login paragraph, the only true body copy.
  static TextStyle get body => _sans(size: 14, weight: FontWeight.w400, height: 1.5, color: AppColors.body);

  /// Form field values. 14px; the spec's 14.5px sat between React's 14 and 15.
  static TextStyle get fieldValue => _sans(size: 14, weight: FontWeight.w400);

  /// 11.5px (18×) — the second line of a card. Not 13px: at 13 the destination
  /// line crowds the name above it and the card grows a row taller.
  static TextStyle get bodySm => _sans(size: 11.5, weight: FontWeight.w400, height: 1.45, color: AppColors.muted);

  /// 11px (16×) — captions and meta lines. React's most used size.
  static TextStyle get caption => _sans(size: 11, weight: FontWeight.w400, height: 1.4, color: AppColors.muted);

  /// 10.5px (10×) — the smallest supporting line, used under a row title where
  /// [caption] would still be too loud.
  static TextStyle get captionSm => _sans(size: 10.5, weight: FontWeight.w400, height: 1.4, color: AppColors.faint);

  // ── Labels ─────────────────────────────────────────────────────────────

  /// 9px, tracking 0.5, uppercase — **48 occurrences, the most-used style in
  /// the design**: the little grey label above every field value.
  static TextStyle get overline => _sans(
        size: 9,
        weight: FontWeight.w500,
        letterSpacing: 0.5,
        color: AppColors.faint,
      );

  /// 10px, tracking 0.9, uppercase — the label that heads a whole section
  /// rather than a single field ("SERVICES", "DAY PLAN").
  static TextStyle get sectionLabel => _sans(
        size: 10,
        weight: FontWeight.w500,
        letterSpacing: 0.9,
        color: AppColors.faint,
      );

  /// 9.5px — status chips and badges.
  static TextStyle get chip => _sans(size: 9.5, weight: FontWeight.w500, letterSpacing: 0.3);

  /// 10.5px — a chip that reads as text rather than a status.
  static TextStyle get chipSoft => _sans(size: 10.5, weight: FontWeight.w500);

  /// 11.5px (19×) — tab labels and small pill buttons.
  static TextStyle get tab => _sans(size: 11.5, weight: FontWeight.w500);

  /// 13px (17×) — the standard button label. React's `text-sm` button.
  static TextStyle get button => _sans(size: 13, weight: FontWeight.w500, letterSpacing: 0.1);

  /// 15px — the login button, the one full-width primary action.
  static TextStyle get buttonLarge => _sans(size: 15, weight: FontWeight.w500, letterSpacing: 0.1);

  /// 9.5px, tracking 0.1 — bottom-nav item label.
  static TextStyle get navLabel => _sans(size: 9.5, weight: FontWeight.w500, letterSpacing: 0.1);

  // ── Mono: numbers, IDs, currency, dates ────────────────────────────────
  //
  // The spec sets figures at 700/800. Its own stylesheet ships only 400/500/600
  // and lets the browser fake the bold; this app bundles the real Bold face so
  // the weight is drawn rather than smeared. 800 maps to 700 — Plex Mono has no
  // heavier cut, which is exactly what the browser falls back to as well.

  /// The one big number on a screen — spec `800 28px`, tracking −1.2
  /// (Payments outstanding, quotation grand total).
  static TextStyle get monoHero => _mono(size: 28, weight: FontWeight.w700, letterSpacing: -1.2);

  /// KPI and card headline figures — spec `700 21px`, tracking −0.6.
  static TextStyle get monoDisplay => _mono(size: 21, weight: FontWeight.w700, letterSpacing: -0.6);

  /// A section's total — spec `700 18px`, tracking −0.5.
  static TextStyle get monoLarge => _mono(size: 18, weight: FontWeight.w700, letterSpacing: -0.5);

  /// Money inside a list row — spec `700 15px`, the most common mono size
  /// (10×), tracking −0.4.
  static TextStyle get monoBase => _mono(size: 15, weight: FontWeight.w700, letterSpacing: -0.4);

  /// A figure that must not outshout the row's own amount — spec `700 13px`.
  static TextStyle get monoStrong => _mono(size: 13, weight: FontWeight.w700);

  /// Record IDs, reference lines, dates — spec `600 11px`.
  static TextStyle get monoSm => _mono(size: 11, weight: FontWeight.w600, color: AppColors.muted);

  /// The smallest mono line — timestamps under a message, file sizes.
  /// Spec `500 9.5px`.
  static TextStyle get monoXs => _mono(size: 9.5, weight: FontWeight.w500, color: AppColors.faint);

  /// Status-bar clock. Sans, not mono, in the spec too: 13px, tracking 0.2.
  static TextStyle get monoClock => _sans(size: 13, weight: FontWeight.w500, letterSpacing: 0.2);
}
