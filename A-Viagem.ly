\version "2.26.0"
% automatically converted by musicxml2ly from -
\pointAndClickOff

%% additional definitions required by the score:
#(define-markup-command (square layout props arg)
   (markup?)
   (let* ((stil (interpret-markup layout props arg))
          (x-size (interval-length (ly:stencil-extent stil X)))
          (y-size (interval-length (ly:stencil-extent stil Y)))
          (axis (if (> x-size y-size) Y X)))
     (interpret-markup
      layout props
      #{
        \markup \box \with-dimension-from #axis \rotate #90 #arg #arg
      #})))

D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = \markup \normal-text \normalsize \fontsize #6.037 "A Viagem"
  composer = \markup \normal-text \normalsize \fontsize #0.037
  \right-column { "Roupa Nova" "Transcrição por Rubens Silva" }
  copyright = \markup \normal-text \normalsize \fontsize #-0.727
  "Rubens Silva 2026"
  "work-title" = "A Viagem"
  "id: copyright" = "Rubens Silva 2026"
  "id: composer" = "Roupa Nova Transcrição por Rubens Silva"
  "id: software" = \markup \column {
    \line { "Sibelius 19.1.0" }
    \line { "Direct export, not from Dolet" }
  }
  "id: encoding-date" = "2026-12-08"
  "id: encoder" = "Rubão"
  "id: encoding-description" = "Sibelius / MusicXML 3.0"
}
#(set-global-staff-size 21)   % tamanho da pauta/notas (era 19.9)
\paper {
  paper-width = 21.0\cm
  paper-height = 29.7\cm
  top-margin = 1.26\cm
  bottom-margin = 1.26\cm
  left-margin = 1.26\cm
  right-margin = 1.26\cm
  % Obriga a partitura a caber em 2 páginas:
  page-count = #2
  indent = 1.5\cm   % recuo de "parágrafo" só no 1º sistema
  short-indent = 0\cm
}
\layout {
  \context {
    \Staff
    printKeyCancellation = ##f
  }
  \context {
    \Score
    doubleRepeatBarType = ":|.|:"
    autoBeaming = ##f
  }
}
PartPOneVoiceOne = \relative e'' {
  \clef "treble" \numericTimeSignature \time 4/4 \key a \major \tempo
  \markup \normal-text \concat { \normal-text \smaller { \fontsize #-2 \rhythm {
        4 } \char ##x2009 = \char ##x2009 80 } } \D e2 \U a,4. \D b16 [ \D cis16
  ] | % 1
  \D d2 \U gis,4. \U a16 [ \U b16 ] | % 2
  \D cis2 \tweak TupletBracket.direction #UP \tuplet 3/2 {
    \U fis,4 \U gis4 \U a4 }
  | % 3
  \D b2 r2 \bar "||" \break % 4
  \mark \markup \square \fontsize #5.242 \bold A \U a8 [ \U a,8 \U cis8 \U a8 ]
  \U a'8 [ \U a,8 \U cis8 \U a8 ] | % 5
  \U gis'8 [ \U gis,8 \U cis8 \U gis'8 ] \D gis8 [ \D cis,8 ] \D gis4 | % 6
  \U a'8 [ \U a,8 \U cis8 \U a8 ] \U a'8 [ \U a,8 \U cis8 \U a8 ] | % 7
  \U <fis fis'>8 [ \U b8 \U cis8 \U fis8 ] \U cis8 [ \U b8 ] \U dis4 | % 8
  \U <b d!>8 [ \U fis8 ] \U <b d>4 \U <fis' b d!>8 [ \U d8 ] \U <fis b>4
  | % 9

  \barNumberCheck #10
  \U <a, cis e a>4 \U a'8 [ \U <a, cis e>8 ] \U <cis fis>8 [ \U a8 \U <cis fis>8
  \U a8 ] | % 10
  \U <fis b cis dis>4 \U cis'8 [ \U a8 ] \U <fis b dis>4 \U b4 | % 11
  \U <b d! e a>4 \U <b d e a>4 \U <b d e gis>2 | \break % 12
  \mark \markup \square \fontsize #5.242 \bold B \U a'8 [ \U a,8 \U cis8 \U fis8
  ] \U a8 [ \U fis8 \U cis8 \U a8 ] | % 13
  \U gis'8 [ \U gis,8 \U cis8 \U gis'8 ] \D <gis cis>8 [ \D cis,8 \D b'8 \D a8 ]
  | % 14
  \U <a, cis>4 \U <a cis e>4 \U <a cis e a>4 \U <a cis e>4 | % 15
  \U <fis fis'>4 \U <fis b>4 \U <fis b fis'>4 \U <fis b>4 | % 16
  \U <fis b d>4 \U <fis b d>4 \U <d' fis b d>4 \U <d fis b d>4 | % 17
  \U <a cis e a>4 \U <a cis e a>4 \U <a cis fis>4 \U <a cis fis>4 | % 18
  \U <fis b cis dis>4 \U cis'8 [ \U a8 ] \U <fis b dis>4 \U <fis b dis>4 | % 19

  \barNumberCheck #20
  \U <b d! e a>4 \U <b d e a>4 \U <b d e gis>2 | % 20
  \mark \markup \square \fontsize #5.242 \bold C \repeat volta 2 {
    \U <a cis e a>4 \U <a cis e a>4 \U <a cis e a>4 \U <a cis e a>4 | % 21
    \U <b e gis b>4 \U <b e gis b>4 \U <a d fis a>4 \U <a cis e a>4 | % 22
    \U <b d fis>4 \U <b d fis>8 [ \U b16 \U cis16 ] \U <a d fis>4 \U <a d fis>4
    | % 23
    \U <d e a>8 [ \U b16 \U <d e a>16 ] \U <d e a>8 [ \U b16 \U <d e a>16 ] \U
    <d e gis>8 [ \U b16 \U <d e gis>16 ] \U <b d e gis>4 | % 24
    \U <cis e b'>4 \U <cis e b'>4 \U <cis e a>4 \U <cis e a>4 | % 25
    \U <b d e a>4 \U <b d e a>4 \U <b d e gis>4 \U <b d e gis>4 | % 26
    \U <b cis gis'>4 \U <b cis gis'>4 \U <a cis fis>4 \U <a cis fis>4
    \alternative {
      \volta 1 {
        | % 27
        \U <d e a>8 [ \U b16 \U <d e a>16 ] \U <d e a>8 [ \U b16 \U <d e a>16 ]
        \U <d e gis>8 [ \U b16 \U <d e gis>16 ] \U <b d e gis>4 }
      \volta 2 {
        | % 28
        \U <d e a>8 [ \U b16 \U <d e a>16 ] \U <d e a>8 [ \U b16 \U <d e a>16 ]
        \U <d e gis>8 [ \U b16 \U <d e gis>16 ] \U <b d e gis>4 }
    }
  }
  | % 29

  \barNumberCheck #30
  \U <b cis e>8 [ \U a8 \U <b cis e>8 \U a8 ] \U <b cis e>8 [ \U a8 \U <b cis e>8
  \U a8 ] | % 30
  \U <b cis e>8 [ \U a8 \U <b cis e>8 \U a8 ] \U <b cis e>8 [ \U a8 \U <b cis e>8
  \U a8 ] | % 31
  \mark \markup \square \fontsize #5.242 \bold D \U a'8 [ \U a,8 \U cis8 \U fis8
  ] \U a8 [ \U fis8 \U cis8 \U a8 ] | % 32
  \U gis'8 [ \U gis,8 \U cis8 \U gis'8 ] \D <gis cis>8 [ \D cis,8 \D b'8 \D a8 ]
  | % 33
  \U <a, cis>4 \U <a cis e>4 \U <a cis e a>4 \U <a cis e>4 | % 34
  \U <fis fis'>4 \U <fis b>4 \U <fis b fis'>4 \U <fis b>4 | % 35
  \mark \markup \square \fontsize #5.242 \bold E \U <b d fis>4 \U <b d fis>4 \U
  <a cis e a>4 \U <a cis e a>4 | % 36
  \U <a d fis a>4 \U <a d fis a>4 \U <a cis e a>4 \U <a cis e a>4 | % 37
  \U <b d fis>4 \U <b d fis>8 [ \U b16 \U cis16 ] \U <a d fis>4 \U <a d fis>4 | % 38
  \U <b d e a>4 \U <b d e a>4 \U <b d e gis>4 \U <b d e gis>4 | % 39

  \barNumberCheck #40
  \U <c es f bes>4 \U <c es f bes>4 \U <c es f a>4 \U <c es f a>4 \break | % 40
  \key bes \major \mark \markup \square \fontsize #5.242 \bold F \repeat volta 2
  {
    \U <bes d f bes>4 \U <bes d f bes>4 \U <bes d f bes>4 \U <bes d f bes>4 | % 41
    \U <c f a c>4 \U <c f a c>4 \U <bes es g bes>4 \U <bes d f bes>4 | % 42
    \U <c es g>4 \U <c es g>8 [ \U c16 \U d16 ] \U <bes es g>4 \U <bes es g>4
    | % 43
    \U <es f bes>8 [ \U c16 \U <es f bes>16 ] \U <es f bes>8 [ \U c16 \U <es f
      bes>16 ] \U <es f a>8 [ \U c16 \U <es f a>16 ] \U <c es f a>4 | % 44
    \U <d f c'>4 \U <d f c'>4 \U <d f bes>4 \U <d f bes>4 | % 45
    \U <c es f bes>4 \U <c es f bes>4 \U <c es f a>4 \U <c es f a>4 | % 46
    \U <c d a'>4 \U <c d a'>4 \U <bes d g>4 \U <bes d g>4 | % 47
    \alternative {
      \volta 1 {
        \U <es f bes>8 [ \U c16 \U <es f bes>16 ] \U <es f bes>8 [ \U c16 \U <es
          f bes>16 ] \U <es f a>8 [ \U c16 \U <es f a>16 ] \U <c es f a>4 }
      \volta 2 {
        | % 48
        \U <es f bes>4 \U <es f bes>4 \D <es f a>8. [ \D <f' a>16 ] \D <f a>4 }
    }
  }
  | % 49

  \barNumberCheck #50
  \mark \markup \square \fontsize #5.242 \bold G
  \U <d, f c'>4 \U <d f c'>4 \U <d f bes>4 \U <d f bes>4 | % 50
  \U <c es f bes>4 \U <c es f bes>4 \U <c es f a>4 \U <c es f a>4 | % 51
  \U <c d a'>4 \U <c d a'>4 \U <bes d g>4 \U <bes d g>4 | % 52
  \U <es f bes>4 \U <es f bes>4 \U <es f a>2 | % 53
   \mark \markup \square \fontsize #5.242 \bold H
  \override TextSpanner.bound-details.left.text = \markup \italic "rall. "
  \D f'2 \startTextSpan \D bes,4. \D c16 [ \D d16 ] | % 54
  \D es2 \U a,2 | % 55
  \U <c, d f>8 [ \U bes8 \U <c d f>8 \U bes8 ] \U <c d f>8 [ \U bes8 \U <c d f>8 \U bes8 ] | % 56
  \U <c d f>8 [ \U bes8 \U <c d f>8 \U bes8 ] \stopTextSpan \U <c d f>2 \fermata \bar "|."}

PartPOneVoiceTwo = {
  % Escrita em altura ABSOLUTA (sem \relative), para ficar mais fácil de conferir
  \clef "bass" \numericTimeSignature \time 4/4 \key a \major
  <gis b cis' e'>4 <gis b cis' e'>4 <fis a cis' e'>4 <fis a cis' e'>4 | % 1
  <e a b d'>4 <e a b d'>4 <e gis b d'>4 <e gis b d'>4 | % 2
  <e gis b cis'>4 <e gis b cis'>8 [ gis8 ] <e fis a cis'>4 <e fis a cis'>4 | % 3
  <e a b d'>4 <e a b d'>8 [ a8 ] <e gis b d'>4. cis,8 \bar "||" % 4
  <fis, fis>2 <fis, fis>2 | % 5
  <eis, eis>2 <eis, eis>2 | % 6
  <e,! e!>2 <e, e>2 | % 7
  <dis, dis>1 | % 8
  <d,! d!>4. <d, d>8 <d, d>4. <d, d>8 | % 9

  \barNumberCheck #10
  <e, e>2 <fis, fis>2 | % 10
  <dis, dis>2 <dis, dis>4. <fis, fis>8 | % 11
  <e, e>4. <e, e>8 <e, e>4. cis,8 | % 12
  <fis, fis>2 <fis, fis>2 | % 13
  <eis, eis>2 <eis, eis>2 | % 14
  <e,! e!>2 <e, e>2 | % 15
  <dis, dis>2 <dis, dis>2 | % 16
  <d,! d!>2 <d, d>2 | % 17
  <e, e>2 <fis, fis>2 | % 18
  <dis, dis>2 <dis, dis>4 <dis, dis>4 | % 19

  \barNumberCheck #20
  <e, e>4 <e, e>4 <e, e>4 <e, e>8 [ e,8 ] | % 20
  \repeat volta 2 {
    <a, e>2 <cis, cis>2 | % 21
    <d, d>2 <d, d>4 <cis, cis>4 | % 22
    <b,, b,>2 <d, d>2 | % 23
    <e, e>2 <e, e>2 | % 24
    <cis, cis>2 <fis, fis>2 | % 25
    <e, e>2 <e, e>2 | % 26
    <e, e>2 <fis, fis>2 | % 27
    \alternative {
      \volta 1 { <e, e>2 <e, e>4. e,8 | } % 28
      \volta 2 { <e, e>2 <e, e>2 | } % 29
    }
  }

  \barNumberCheck #30
  <a, e>1 ~ | % 30
  <a, e>1 | % 31
  <fis, fis>2 <fis, fis>2 | % 32
  <eis, eis>2 <eis, eis>2 | % 33
  <e,! e!>2 <e, e>2 | % 34
  <dis, dis>2 <dis, dis>2 | % 35
  <b, fis>2 <cis, cis>2 | % 36
  <d, d>2 <cis, cis>2 | % 37
  <b, fis>2 <d, d>2 | % 38
  <e, e>2 <e, e>2 | % 39

  \barNumberCheck #40
  <f, f>2 <f, f>2 | % 40
  \key bes \major
  \repeat volta 2 {
    <bes, f>2 <d, d>2 | % 41
    <es, es>2 <es, es>4 <d, d>4 | % 42
    <c, c>2 <es, es>2 | % 43
    <f, f>2 <f, f>2 | % 44
    <d, d>2 <g, g>2 | % 45
    <f, f>2 <f, f>2 | % 46
    <f, f>2 <g, g>2 | % 47
    \alternative {
      \volta 1 { <f, f>2 <f, f>4. f,8 | } % 48
      \volta 2 { <f, f>2 <f, f>2 | } % 49
    }
  }

  \barNumberCheck #50
  <d, d>2 <g, g>2 | % 50
  <f, f>2 <f, f>2 | % 51
  <f, f>2 <g, g>2 | % 52
  <f, f>2 <f, f>2 | % 53
  <a c' d' f'>2 <g bes d' f'>2 | % 54
  <f bes c' es'>2 <f a c' es'>2 | % 55
  <bes, f>1 ~ | % 56
  <bes, f>1 \fermata \bar "|." % 57
}


% The score definition
\score {
  \new PianoStaff <<
    \context Staff = "1" <<
      \mergeDifferentlyDottedOn
      \mergeDifferentlyHeadedOn
      \context Voice = "PartPOneVoiceOne" {
        \PartPOneVoiceOne
      }
    >>
    \context Staff = "2" <<
      \mergeDifferentlyDottedOn
      \mergeDifferentlyHeadedOn
      \context Voice = "PartPOneVoiceTwo" {
        \PartPOneVoiceTwo
      }
    >>
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  \midi { \tempo 4 = 80 }
}