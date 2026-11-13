// Symbols and operators of the book, imported by every chapter:
// `#import "symbols.typ": *`.
// Names of operators stay upright in italic statements, where words inside
// formulas take the text font (`words-in-formulas` of statements.typ):
// their text carries this label.
#let operator-name(name) = math.class(
  "normal",
  math.upright[#name<operator-name>],
)

// Bold upright letters, as printed: the integers $ZZ$, the rationals $QQ$,
// the reals $RR$, the complex numbers $CC$, a field $kk$, the quaternion
// units `bf(i)`, a vector `bf(x)`.
#let bf(body) = math.upright(math.bold(body))
// The bold letters of Unicode, set as math letters (so that «nZ» stays
// tight); a bookmark keeps them («𝐙-modules», «V as a 𝐤[x]-module»).
#let ZZ = $𝐙$
#let QQ = $𝐐$
#let RR = $𝐑$
#let CC = $𝐂$
#let kk = $𝐤$

#let Hom = math.op("Hom")
#let End = math.op("End")
#let Ker = math.op("Ker")
// The image of a map; Typst's own `Im` is ℑ.
#let Im = math.op("Im")
#let ann = math.op("ann")
#let char = math.op("char")
#let det = math.op("det")
#let deg = math.op("deg")
#let rank = math.op("rank")
#let diag = math.op("diag")
#let adj = math.op("adj")
// The product dot on the baseline, spaced as a binary operator, as printed:
// «1 . 0 = 0», «φ(1 . 1)», «2³ . 3² . 5» (pp. 13, 78, 155).
#let ldot = math.class("binary", ".")
// The characteristic polynomial (Ch. 11).
#let ch = math.op("ch")
