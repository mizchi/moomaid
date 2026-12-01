///|
#derive(Debug, Eq)
pub struct DiagramColors {
  bg : String
  fg : String
  line : String
  accent : String
  muted : String
  surface : String
  border : String
}

///|
#derive(Debug, Eq)
pub struct SvgOptions {
  bg : String?
  fg : String?
  line : String?
  accent : String?
  muted : String?
  surface : String?
  border : String?
  font : String?
  transparent : Bool?
  padding : Int32?
  title : String?
  description : String?
  debug_layout : Bool?
}

///|
#derive(Debug, Eq)
pub(all) struct Options {
  use_ascii : Bool
  padding_x : Int32
  padding_y : Int32
  box_border_padding : Int32
  max_width : Int32
}

///|
#derive(Debug, Eq)
struct Defaults {
  bg : String
  fg : String
}

///|
let defaults : Defaults = { bg: "#FFFFFF", fg: "#27272A", }

///|
fn default_render_options() -> SvgOptions {
  {
    bg: None,
    fg: None,
    line: None,
    accent: None,
    muted: None,
    surface: None,
    border: None,
    font: Some("Inter"),
    transparent: Some(false),
    padding: Some(20),
    title: None,
    description: None,
    debug_layout: Some(false),
  }
}

///|
fn default_ascii_options() -> Options {
  {
    use_ascii: false,
    padding_x: 2,
    padding_y: 1,
    box_border_padding: 1,
    max_width: 0,
  }
}

///|
fn[T] opt_or(value : T?, fallback : T) -> T {
  match value {
    Some(v) => v
    None => fallback
  }
}

///|
fn build_colors(options : SvgOptions) -> DiagramColors {
  let bg = opt_or(options.bg, defaults.bg)
  let fg = opt_or(options.fg, defaults.fg)
  let line = opt_or(options.line, fg)
  let accent = opt_or(options.accent, fg)
  let muted = opt_or(options.muted, fg)
  let surface = opt_or(options.surface, bg)
  let border = opt_or(options.border, fg)
  { bg, fg, line, accent, muted, surface, border, }
}

///|
fn resolve_font(options : SvgOptions) -> String {
  opt_or(options.font, "Inter")
}

///|
fn resolve_transparent(options : SvgOptions) -> Bool {
  opt_or(options.transparent, false)
}

///|
fn resolve_svg_padding(options : SvgOptions) -> Int32 {
  opt_or(options.padding, 20)
}

///|
fn resolve_debug_layout(options : SvgOptions) -> Bool {
  opt_or(options.debug_layout, false)
}

///|
fn from_syntree_theme(theme : @highlight.HighlightTheme) -> DiagramColors {
  {
    bg: theme.background,
    fg: theme.foreground,
    line: theme.punctuation,
    accent: theme.keyword,
    muted: theme.comment,
    surface: theme.background,
    border: theme.punctuation,
  }
}

///|
fn make_themes() -> Map[String, DiagramColors] {
  let map : Map[String, DiagramColors] = Map([])
  map.set("github-dark", from_syntree_theme(@highlight.github_dark()))
  map.set("github-light", from_syntree_theme(@highlight.github_light()))
  map.set("one-dark-pro", from_syntree_theme(@highlight.one_dark_pro()))
  map.set("vitesse-dark", from_syntree_theme(@highlight.vitesse_dark()))
  map
}

///|
pub let themes : Map[String, DiagramColors] = make_themes()

///|
pub extend DiagramColors with @debug.Debug::{to_repr}

///|
pub extend DiagramColors with Eq::{not_equal, equal}

///|
pub extend SvgOptions with @debug.Debug::{to_repr}

///|
pub extend SvgOptions with Eq::{not_equal, equal}

///|
pub extend Options with @debug.Debug::{to_repr}

///|
pub extend Options with Eq::{not_equal, equal}

///|
pub extend Defaults with @debug.Debug::{to_repr}

///|
pub extend Defaults with Eq::{not_equal, equal}
