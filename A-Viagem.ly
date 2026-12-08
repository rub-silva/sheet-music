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
  "Roupa Nova Transcrição por Rubens Silva"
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
#(set-global-staff-size 19.916929133858268)
\paper {
  paper-width = 21.0\cm
  paper-height = 29.7\cm
  top-margin = 1.26\cm
  bottom-margin = 1.26\cm
  left-margin = 1.26\cm
  right-margin = 1.26\cm
  system-system-spacing.basic-distance = 13.2
  indent = 2.35\cm
  short-indent = 2.2\cm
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
  \clef "treble" \numericTimeSignature \time 4/4 \key a \major \pageBreak \tempo
  \markup \normal-text \concat { \normal-text \smaller { \fontsize #-2 \rhythm {
        4 } \char ##x2009 = \char ##x2009 80 } } \D e2 \U a,4. \D b16 [ \D cis16
  ] | % 1
  \D d2 \U gis,4. \U a16 [ \U b16 ] | % 2
  \D cis2 \tweak TupletBracket.direction #UP \tuplet 3/2 {
    \U fis,4*255/256 \U gis4*513/512 \U a4*513/512 }
  | % 3
  \D b2 r2 \bar "||" % 4
  \mark \markup \square \fontsize #5.242 \bold A \U a8 [ \U a,8 \U cis8 \U a8 ]
  \U a'8 [ \U a,8 \U cis8 \U a8 ] \break | % 5
  \U gis'8 [ \U gis,8 \U cis8 \U gis'8 ] \D gis8 [ \D cis,8 ] \D gis4 | % 6
  \U a'8 [ \U a,8 \U cis8 \U a8 ] \U a'8 [ \U a,8 \U cis8 \U a8 ] | % 7
  \U <fis fis'>8 [ \U b8 \U cis8 \U fis8 ] \U cis8 [ \U b8 ] \U dis4 | % 8
  \U <b d!>8 [ \U fis8 ] \U <b d>4 \U <fis' b d!>8 [ \U d8 ] \U <fis b>4 \break
  | % 9

  \barNumberCheck #10
  \U <a, cis e a>4 \U a'8 [ \U <a, cis e>8 ] \U <cis fis>8 [ \U a8 \U <cis fis>8
  \U a8 ] | % 10
  \U <fis b cis dis>4 \U cis'8 [ \U a8 ] \U <fis b dis>4 \U b4 | % 11
  \U <b d! e a>4 \U <b d e a>4 \U <b d e gis>2 | % 12
  \mark \markup \square \fontsize #5.242 \bold B \U a'8 [ \U a,8 \U cis8 \U fis8
  ] \U a8 [ \U fis8 \U cis8 \U a8 ] \break | % 13
  \U gis'8 [ \U gis,8 \U cis8 \U gis'8 ] \D <gis cis>8 [ \D cis,8 \D b'8 \D a8 ]
  | % 14
  \U <a, cis>4 \U <a cis e>4 \U <a cis e a>4 \U <a cis e>4 | % 15
  \U <fis fis'>4 \U <fis b>4 \U <fis b fis'>4 \U <fis b>4 | % 16
  \U <fis b d>4 \U <fis b d>4 \U <d' fis b d>4 \U <d fis b d>4 | % 17
  \U <a cis e a>4 \U <a cis e a>4 \U <a cis fis>4 \U <a cis fis>4 \break | % 18
  \U <fis b cis dis>4 \U cis'8 [ \U a8 ] \U <fis b dis>4 \U <fis b dis>4 | % 19

  \barNumberCheck #20
  \U <b d! e a>4 \U <b d e a>4 \U <b d e gis>2 \bar "||" % 20
  \mark \markup \square \fontsize #5.242 \bold C \repeat volta 2 {
    \U <a cis e a>4 \U <a cis e a>4 \U <a cis e a>4 \U <a cis e a>4 | % 21
    \U <b e gis b>4 \U <b e gis b>4 \U <a d fis a>4 \U <a cis e a>4 \break | % 22
    \U <b d fis>4 \U <b d fis>8 [ \U b16 \U cis16 ] \U <a d fis>4 \U <a d fis>4
    | % 23
    \U <d e a>8 [ \U b16 \U <d e a>16 ] \U <d e a>8 [ \U b16 \U <d e a>16 ] \U
    <d e gis>8 [ \U b16 \U <d e gis>16 ] \U <b d e gis>4 | % 24
    \U <cis e b'>4 \U <cis e b'>4 \U <cis e a>4 \U <cis e a>4 | % 25
    \U <b d e a>4 \U <b d e a>4 \U <b d e gis>4 \U <b d e gis>4 \pageBreak | % 26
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
  \break | % 29

  \barNumberCheck #30
  \U <b cis e>8 [ \U a8 \U <b cis e>8 \U a8 ] \U <b cis e>8 [ \U a8 \U <b cis e>8
  \U a8 ] | % 30
  \U <b cis e>8 [ \U a8 \U <b cis e>8 \U a8 ] \U <b cis e>8 [ \U a8 \U <b cis e>8
  \U a8 ] | % 31
  \mark \markup \square \fontsize #5.242 \bold D \U a'8 [ \U a,8 \U cis8 \U fis8
  ] \U a8 [ \U fis8 \U cis8 \U a8 ] | % 32
  \U gis'8 [ \U gis,8 \U cis8 \U gis'8 ] \D <gis cis>8 [ \D cis,8 \D b'8 \D a8 ]
  \break | % 33
  \U <a, cis>4 \U <a cis e>4 \U <a cis e a>4 \U <a cis e>4 | % 34
  \U <fis fis'>4 \U <fis b>4 \U <fis b fis'>4 \U <fis b>4 | % 35
  \mark \markup \square \fontsize #5.242 \bold E \U <b d fis>4 \U <b d fis>4 \U
  <a cis e a>4 \U <a cis e a>4 | % 36
  \U <a d fis a>4 \U <a d fis a>4 \U <a cis e a>4 \U <a cis e a>4 | % 37
  \U <b d fis>4 \U <b d fis>8 [ \U b16 \U cis16 ] \U <a d fis>4 \U <a d fis>4 | % 38
  \U <b d e a>4 \U <b d e a>4 \U <b d e gis>4 \U <b d e gis>4 \break | % 39

  \barNumberCheck #40
  \U <c es f bes>4 \U <c es f bes>4 \U <c es f a>4 \U <c es f a>4 \bar "||" % 40
  \key bes \major \mark \markup \square \fontsize #5.242 \bold F \repeat volta 2
  {
    \U <bes d f bes>4 \U <bes d f bes>4 \U <bes d f bes>4 \U <bes d f bes>4 | % 41
    \U <c f a c>4 \U <c f a c>4 \U <bes es g bes>4 \U <bes d f bes>4 | % 42
    \U <c es g>4 \U <c es g>8 [ \U c16 \U d16 ] \U <bes es g>4 \U <bes es g>4
    \break | % 43
    \U <es f bes>8 [ \U c16 \U <es f bes>16 ] \U <es f bes>8 [ \U c16 \U <es f
      bes>16 ] \U <es f a>8 [ \U c16 \U <es f a>16 ] \U <c es f a>4 | % 44
    \U <d f c'>4 \U <d f c'>4 \U <d f bes>4 \U <d f bes>4 | % 45
    \U <c es f bes>4 \U <c es f bes>4 \U <c es f a>4 \U <c es f a>4 | % 46
    \U <c d a'>4 \U <c d a'>4 \U <bes d g>4 \U <bes d g>4 \break | % 47
    \alternative {
      \volta 1 {
        \U <es f bes>8 [ \U c16 \U <es f bes>16 ] \U <es f bes>8 [ \U c16 \U <es
          f bes>16 ] \U <es f a>8 [ \U c16 \U <es f a>16 ] \U <c es f a>4 }
      \volta 2 {
        | % 48
        \U <es f bes>4 \U <es f bes>4 \D <es f a>8. [ \D f'16 ] a16 \D f4 a4 }
    }
  }
  | % 49

  \barNumberCheck #50
  \mark \markup \square \fontsize #5.242 \bold G \U d,,4 f4 c'4 \U d,4 f4 c'4 \U
  d,4 f4 bes4 \U d,4 f4 bes4 | % 50
  \U c,4 es4 f4 bes4 \U c,4 es4 f4 bes4 \U c,4 es4 f4 a4 \U c,4 es4 f4 a4 | % 51
  \U c,4 d4 a'4 \U c,4 d4 a'4 \U bes,4 d4 g4 \U bes,4 d4 g4 \pageBreak | % 52
  \U es4 f4 bes4 \U es,4 f4 bes4 \U es,2 f2 a2 | % 53
  \mark \markup \square \fontsize #5.242 \bold H \D f'2 -\markup "rit." \D bes,4.
  \D c16 [ \D d16 ] | % 54
  \D es2 \U a,2 | % 55
  \U c,8 [ d8 f8 \U bes,8 \U c8 d8 f8 \U bes,8 ] \U c8 [ d8 f8 \U bes,8 \U c8 d8
  f8 \U bes,8 ] | % 56
  \U c8 [ d8 f8 \U bes,8 \U c8 d8 f8 \U bes,8 ] \U c2 \fermata d2 f2 \bar "|."
}

PartPOneVoiceTwo = \relative gis {
  \clef "bass" \numericTimeSignature \time 4/4 \key a \major \pageBreak \D <gis
    b cis e>4 \D <gis b cis e>4 \D <fis a cis e>4 \D <fis a cis e>4 | % 1
  \D <e a b d>4 \D <e a b d>4 \D <e gis b d>4 \D <e gis b d>4 | % 2
  \D <e gis b cis>4 \D <e gis b cis>8 [ \D gis8 ] \D <e fis a cis>4 \D <e fis a
    cis>4 s1 \bar "||" % 4
  \D e4 a4 b4 d4 \D e,8 [ a8 b8 d8 \D a8 ] \D e4. gis4.*2/3 b4.*2/3 d4.*2/3 \U
  cis,,8 | % 4
  \U fis2 fis'2 \U fis,2 fis'2 \break | % 5
  \U eis,2 eis'2 \U eis,2 eis'2 | % 6
  \U e,!2 e'!2 \U e,2 e'2 | % 7
  dis,1 dis'1 | % 8
  \U d,!4. d'!4.*2/3 \U d,8 d'8 \U d,4. d'4.*2/3 \U d,8 d'8 \break | % 9

  \barNumberCheck #10
  \U e,2 e'2 \U fis,2 fis'2 | % 10
  \U dis,2 dis'2 \U dis,4. dis'4.*2/3 \U fis,8 fis'8 | % 11
  \U e,4. e'4.*2/3 \U e,8 e'8 \U e,4. e'4.*2/3 \U cis,8 | % 12
  \U fis2 fis'2 \U fis,2 fis'2 \break | % 13
  \U eis,2 eis'2 \U eis,2 eis'2 | % 14
  \U e,!2 e'!2 \U e,2 e'2 | % 15
  \U dis,2 dis'2 \U dis,2 dis'2 | % 16
  \U d,!2 d'!2 \U d,2 d'2 | % 17
  \U e,2 e'2 \U fis,2 fis'2 \break | % 18
  \U dis,2 dis'2 \U dis,4 dis'4 \U dis,4 dis'4 \bar "||" % 20
  \U e,4 e'4 \U e,4 e'4 \U e,4 e'4 \U e,8 [ e'8 \U e,8 ] \repeat volta 2 {
    | % 20
    \U a2 e'2 \U cis,2 cis'2 | % 21
    \U d,2 d'2 \U d,4 d'4 \U cis,4 cis'4 \break | % 22
    \U b,2 b'2 \U d,2 d'2 | % 23
    \U e,2 e'2 \U e,2 e'2 | % 24
    \U cis,2 cis'2 \U fis,2 fis'2 | % 25
    \U e,2 e'2 \U e,2 e'2 \pageBreak | % 26
    \U e,2 e'2 \U fis,2 fis'2 \alternative {
      \volta 1 {
      }
      \volta 2 {
      }
    }
  }
  | % 27
  \U e,2 e'2 \U e,4. e'4.*2/3 \U e,8 | % 28
  \U e2 e'2 \U e,2 e'2 \break | % 29

  \barNumberCheck #30
  a,1 _~ e'1 ^~ | % 30
  a,1 e'1 | % 31
  \U fis,2 fis'2 \U fis,2 fis'2 | % 32
  \U eis,2 eis'2 \U eis,2 eis'2 \break | % 33
  \U e,!2 e'!2 \U e,2 e'2 | % 34
  \U dis,2 dis'2 \U dis,2 dis'2 | % 35
  \D b2 fis'2 \U cis,2 cis'2 | % 36
  \U d,2 d'2 \U cis,2 cis'2 | % 37
  \D b2 fis'2 \U d,2 d'2 | % 38
  \U e,2 e'2 \U e,2 e'2 \break |
  \U f,2 f'2 \U f,2 f'2 | % 40
  \key bes \major \repeat volta 2 {
    \D bes,2 f'2 \U d,2 d'2 | % 41
    \U es,2 es'2 \U es,4 es'4 \U d,4 d'4 | % 42
    \U c,2 c'2 \U es,2 es'2 \break | % 43
    \U f,2 f'2 \U f,2 f'2 | % 44
    \U d,2 d'2 \U g,2 g'2 | % 45
    \U f,2 f'2 \U f,2 f'2 | % 46
    \U f,2 f'2 \U g,2 g'2 \break | % 47
    \alternative {
      \volta 1 {
      }
      \volta 2 {
      }
    }
  }
  \U f,2 f'2 \U f,4. f'4.*2/3 \U f,8 | % 48
  \U f2 f'2 \U f,2 f'2 | % 49

  \barNumberCheck #50
  \U d,2 d'2 \U g,2 g'2 | % 50
  \U f,2 f'2 \U f,2 f'2 | % 51
  \U f,2 f'2 \U g,2 g'2 \pageBreak | % 52
  \U f,2 f'2 \U f,2 f'2 | % 53
  \D a2 c2 d2 f2 \D g,2 bes2 d2 f2 | % 54
  \D f,2 bes2 c2 es2 \D f,2 a2 c2 es2 | % 55
  bes,1 _~ f'1 ^~ \bar "|." % 56
  bes,1 \fermata f'1 }


% The score definition
\score {
  <<
    \new StaffGroup \with {
      systemStartDelimiter = #'SystemStartBrace
    } <<
      \new PianoStaff <<
        \set PianoStaff.instrumentName = \markup \concat { Piano }
        \set PianoStaff.shortInstrumentName = \markup \concat { "Pno." }
        \context Staff = "1" <<
          \mergeDifferentlyDottedOn
          \mergeDifferentlyHeadedOn
          \context Voice = "PartPOneVoiceOne" {
            \PartPOneVoiceOne
          }
        >>
        \context Staff = "2" <<
          \override Staff.BarLine.allow-span-bar = ##f
          \mergeDifferentlyDottedOn
          \mergeDifferentlyHeadedOn
          \context Voice = "PartPOneVoiceTwo" {
            \PartPOneVoiceTwo
          }
        >>
      >>
    >>
  >>
  \layout {}
  % To create MIDI output, uncomment the following line:
  % \midi { \tempo 4 = 100 }
}

