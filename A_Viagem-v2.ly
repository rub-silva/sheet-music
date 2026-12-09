\version "2.26.0"

\header {
title = "A Viagem"
composer = \markup \right-column { "Roupa Nova" "Transcrição por Rubens Silva" }
copyright = "Rubens Silva 2026"
}

#(set-global-staff-size 23)
\paper {
page-count = #2
}

maoDireita = \relative e'' {
\clef "treble" \numericTimeSignature \time 4/4 \key a \major \tempo 4 = 80
e2 a,4. b16 cis |
d2 gis,4. a16 b |
cis2 \tuplet 3/2 { fis,4 gis a } |
b2 r \bar "||"
\mark \default a8 a, cis a a' a, cis a |
gis' gis, cis gis' gis cis, gis4 |
a'8 a, cis a a' a, cis a |
<fis fis'> b cis fis cis b dis4 |
<b d!>8 fis <b d>4 <fis' b d!>8 d <fis b>4 |
<a, cis e a> a'8 <a, cis e> <cis fis> a <cis fis> a |
<fis b cis dis>4 cis'8 a <fis b dis>4 b |
<b d! e a> <b d e a> <b d e gis>2 |
\mark \default a'8 a, cis fis a fis cis a |
gis' gis, cis gis' <gis cis> cis, b' a |
<a, cis>4 <a cis e> <a cis e a> <a cis e> |
<fis fis'> <fis b> <fis b fis'> <fis b> |
<fis b d> q <d' fis b d> <d fis b d> |
<a cis e a> q <a cis fis> q |
<fis b cis dis> cis'8 a <fis b dis>4 q |
<b d! e a> <b d e a> <b d e gis>2 |
\mark \default \repeat volta 2 {
<a cis e a>4 q q q |
<b e gis b> q <a d fis a> <a cis e a> |
<b d fis> q8 b16 cis <a d fis>4 q |
<d e a>8 b16 <d e a> q8 b16 <d e a> <d e gis>8 b16 <d e gis> <b d e gis>4 |
<cis e b'> q <cis e a> q |
<b d e a> q <b d e gis> q |
<b cis gis'> q <a cis fis> q |
\alternative {
\volta 1 {
<d e a>8 b16 <d e a> q8 b16 <d e a> <d e gis>8 b16 <d e gis> <b d e gis>4 |
}
\volta 2 {
<d e a>8 b16 <d e a> q8 b16 <d e a> <d e gis>8 b16 <d e gis> <b d e gis>4 |
}
}
}
<b cis e>8 a <b cis e> a <b cis e> a <b cis e> a |
<b cis e> a <b cis e> a <b cis e>2 |
\mark \default a'8 a, cis fis a fis cis a |
gis' gis, cis gis' <gis cis> cis, b' a |
<a, cis>4 <a cis e> <a cis e a> <a cis e> |
<fis fis'> <fis b> <fis b fis'> <fis b> |
\mark \default <b d fis> q <a cis e a> q |
<a d fis a> q <a cis e a> q |
<b d fis> q8 b16 cis <a d fis>4 q |
<b d e a> q <b d e gis> q |
<c es f bes> q <c es f a> q |
\key bes \major \mark \default \repeat volta 2 {
<bes d f bes> q q q |
<c f a c> q <bes es g bes> <bes d f bes> |
<c es g> q8 c16 d <bes es g>4 q |
<es f bes>8 c16 <es f bes> q8 c16 <es f bes> <es f a>8 c16 <es f a> <c es f a>4 |
<d f c'> q <d f bes> q |
<c es f bes> q <c es f a> q |
<c d a'> q <bes d g> q |
\alternative {
\volta 1 {
<es f bes>8 c16 <es f bes> q8 c16 <es f bes> <es f a>8 c16 <es f a> <c es f a>4 |
}
\volta 2 {
<es f bes> q <es f a>8. <f' a>16 <f a>4 |
}
}
}
\mark \default <d, f c'> <d f c'> <d f bes> q |
<c es f bes> q <c es f a> q |
<c d a'> q <bes d g> q |
<es f bes> q <es f a>2 |
\mark \default \override TextSpanner.bound-details.left.text = \markup \italic "rall. " f'\startTextSpan bes,4. c16 d |
es2 a, |
<c, d f>8 bes <c d f> bes <c d f> bes <c d f> bes |
<c d f> bes <c d f> bes\stopTextSpan <c d f>2\fermata \bar "|."
}

maoEsquerda = {
% Escrita em altura ABSOLUTA (sem \relative), para ficar mais fácil de conferir
\clef "bass" \numericTimeSignature \time 4/4 \key a \major
<gis b cis' e'>4 q <fis a cis' e'> q |
<e a b d'> q <e gis b d'> q |
<e gis b cis'> q8 gis <e fis a cis'>4 q |
<e a b d'> q8 a <e gis b d'>4. cis,8 \bar "||"
<fis, fis>2 q |
<eis, eis> q |
<e,! e!> <e, e> |
<dis, dis>1 |
<d,! d!>4. <d, d>8 q4. q8 |
<e, e>2 <fis, fis> |
<dis, dis> q4. <fis, fis>8 |
<e, e>4. q8 q4. cis,8 |
<fis, fis>2 q |
<eis, eis> q |
<e,! e!> <e, e> |
<dis, dis> q |
<d,! d!> <d, d> |
<e, e> <fis, fis> |
<dis, dis> q4 q |
<e, e> q q q8 e, |
\repeat volta 2 {
<a, e>2 <cis, cis> |
<d, d> q4 <cis, cis> |
<b,, b,>2 <d, d> |
<e, e> q |
<cis, cis> <fis, fis> |
<e, e> q |
q <fis, fis> |
\alternative {
\volta 1 {
<e, e> q4. e,8 |
}
\volta 2 {
<e, e>2 q |
}
}
}
<a, e>1~ |
q |
<fis, fis>2 q |
<eis, eis> q |
<e,! e!> <e, e> |
<dis, dis> q |
<b, fis> <cis, cis> |
<d, d> <cis, cis> |
<b, fis> <d, d> |
<e, e> q |
<f, f> q |
\key bes \major \repeat volta 2 {
<bes, f> <d, d> |
<es, es> q4 <d, d> |
<c, c>2 <es, es> |
<f, f> q |
<d, d> <g, g> |
<f, f> q |
q <g, g> |
\alternative {
\volta 1 {
<f, f> q4. f,8 |
}
\volta 2 {
<f, f>2 q |
}
}
}
<d, d> <g, g> |
<f, f> q |
q <g, g> |
<f, f> q |
<a c' d' f'> <g bes d' f'> |
<f bes c' es'> <f a c' es'> |
<bes, f>1~ |
q\fermata \bar "|."
}

\score {
\new PianoStaff <<
\new Staff \maoDireita
\new Staff \maoEsquerda
>>
\layout {
\context { \Score rehearsalMarkFormatter = #format-mark-box-alphabet }
}
\midi { }
}
