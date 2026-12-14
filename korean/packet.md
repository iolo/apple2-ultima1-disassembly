# 울티마 I 한국어판 검토본

Review SHA-256 9dace43ea6adb9c95b3350972279ae55e3a47e2ec00ac117e4b6d549049499b9

[용어 및 입력 안내](glossary.md) · [검토 절차](README.md)

Each ◆ stands for one native frame glyph. The text previews use one cell per syllable or Latin character. Browser font widths vary. The byte column counts original game bytes and UTF-8 draft bytes including placeholders. Native Korean encoding follows approval.

## Screen previews

~~~text
GEN · A / B






            ◆◆◆ 울티마 I ◆◆◆

              가장 어두운
              지하 미궁에서
             깊은 우주까지!


       a) 새 인물 만들기
       b) 이전 게임 계속하기

             선택하시오:

GEN · Attributes
        ◆ 인물 만들기 ◆


     남은 능력치 점수: 30

          ◆힘..............10
          ◆민첩성............10
          ◆지구력............10
          ◆매력.............10
          ◆지혜.............10
          ◆지능.............10




  위아래 화살표로 커서를 옮기시오.
  리턴과 / 키로도 이동할 수 있소.
  왼쪽 화살표로 능력치를 낮추고
  오른쪽 화살표로 높이시오.
  다 마치면 스페이스 키를 누르시오.
  처음 메뉴로 돌아가려면 ESC를 누르시오.

GEN · 8cbb
        ◆ 인물 만들기 ◆















  종족을 고르시오:

           a) 인간
           b) 엘프
           c) 드워프
           d) 보빗

GEN · 8d5e
        ◆ 인물 만들기 ◆















  성별을 고르시오:

           a) 남성
           b) 여성

GEN · 8dd4
        ◆ 인물 만들기 ◆















  직업을 고르시오:

           a) 전사
           b) 성직자
           c) 마법사
           d) 도적

OUT · HUD




















                               생명력  9999
 발견: 단검!                       식량   9999
종료 - 저장 중... 저장 완료.            경험치  9999
                               소지금  9999

MAKE.INDATA.frame.0





                    ORIGIN 제공

MAKE.INDATA.frame.1





                베스트셀러 컴퓨터 롤플레잉 게임
                 새로운 판으로 돌아오다...

MAKE.INDATA.frame.2





                 로드 브리티시의 판타지 걸작
                  그 원작을 만나다...

MAKE.INDATA.frame.3





                ...가장 어두운 지하 미궁에서
                    깊은 우주까지!

MAKE.INDATA.frame.4





                      울티마 I

NIF
은빛 번개가 비처럼 쏟아지며 몬데인의 죽음을 알린다.
마법사가 숨을 거두며 내지른 비명에 깃든 마력이
귓전에 울린다. 그대가 피한 수많은 운명이
머릿속을 스쳐 지나간다.
한순간에 천 년이 흐르고
그대는 기묘한 잠에 빠져든다.

눈을 뜨니 낯선 곳이다.
벨벳 옷을 입은 위엄 있는 청년이
그대를 부축해 일으켜 세운다.
눈앞에는 수천 명이 존경에 찬 눈길로
그대를 바라보고 있다.

"용사여, 그대가 몸을 아끼지 않고 용맹을 떨쳐
우리 백성을 구했도다.
우리의 감사만으로 그대가 살아가기에 부족하다면,
나 로드 브리티시가 여기서 명하노니
이제부터 영원히 소사리아 온 나라가
그대를 섬기리라.
그리되게 하라."
~~~

## Composed examples

The examples combine lookup entries, prompts and generated fields. The longest player name uses 13 letters. Numeric tests include 255 and 65535.

~~~text
MI.U1.vocabulary.080
북쪽

MI.U1.vocabulary.081
남쪽

MI.U1.vocabulary.082
동쪽

MI.U1.vocabulary.083
서쪽

MI.U1.vocabulary.084
대기

MI.U1.vocabulary.085
가속

MI.U1.vocabulary.086
공격

MI.U1.vocabulary.087
탑승

MI.U1.vocabulary.088
주문

MI.U1.vocabulary.089
버리기

MI.U1.vocabulary.090
진입

MI.U1.vocabulary.091
발사

MI.U1.vocabulary.092
줍기

MI.U1.vocabulary.093
초공간 도약

MI.U1.vocabulary.094
주변 조사

MI.U1.vocabulary.095
오르내리기

MI.U1.vocabulary.096
소리

MI.U1.vocabulary.097
열기

MI.U1.vocabulary.098
종료 - 저장 중...

MI.U1.vocabulary.099
장비 선택 W무기,A갑옷,S주문:

MI.U1.vocabulary.100
훔치기

MI.U1.vocabulary.101
거래

MI.U1.vocabulary.102
잠금 해제

MI.U1.vocabulary.103
시점

MI.U1.vocabulary.104
내리기

MI.U1.vocabulary.105
상태

GEN MI.U1.vocabulary.038
          ◆힘..............99

GEN MI.U1.vocabulary.039
          ◆민첩성............99

GEN MI.U1.vocabulary.040
          ◆지구력............99

GEN MI.U1.vocabulary.041
          ◆매력.............99

GEN MI.U1.vocabulary.042
          ◆지혜.............99

GEN MI.U1.vocabulary.043
          ◆지능.............99

GEN.inline.8e67
이름을 입력하시오: Abcdefghijklm

GEN.inline.9255
지울까요? 대상: U1.PLAYER123456  (Y-N)

MI.U1.disk
 울티마 디스크를 넣으시오

MI.U1.disk
 플레이어 디스크를 넣으시오

Inventory 1/65/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 인간 전사

Inventory 1/65/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 인간 전사

Inventory 1/66/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 인간 성직자

Inventory 1/66/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 인간 성직자

Inventory 1/67/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 인간 마법사

Inventory 1/67/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 인간 마법사

Inventory 1/68/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 인간 도적

Inventory 1/68/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 인간 도적

Inventory 2/65/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 엘프 전사

Inventory 2/65/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 엘프 전사

Inventory 2/66/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 엘프 성직자

Inventory 2/66/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 엘프 성직자

Inventory 2/67/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 엘프 마법사

Inventory 2/67/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 엘프 마법사

Inventory 2/68/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 엘프 도적

Inventory 2/68/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 엘프 도적

Inventory 3/65/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 드워프 전사

Inventory 3/65/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 드워프 전사

Inventory 3/66/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 드워프 성직자

Inventory 3/66/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 드워프 성직자

Inventory 3/67/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 드워프 마법사

Inventory 3/67/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 드워프 마법사

Inventory 3/68/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 드워프 도적

Inventory 3/68/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 드워프 도적

Inventory 4/65/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 보빗 전사

Inventory 4/65/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 보빗 전사

Inventory 4/66/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 보빗 성직자

Inventory 4/66/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 보빗 성직자

Inventory 4/67/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 보빗 마법사

Inventory 4/67/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 보빗 마법사

Inventory 4/68/0
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 남성 보빗 도적

Inventory 4/68/1
◆ 소지품 ◆

이름: Abcdefghijklm
레벨 10 여성 보빗 도적

MI.U1.inline.8876
Abcdefghijklm, 그대는 죽었다.

MI.U1.places.000
로드 브리티시 성

MI.U1.places.001
잃어버린 왕의 성

MI.U1.places.002
지식의 탑

MI.U1.places.003
수호의 기둥

MI.U1.places.004
페리니아 지하 미궁

MI.U1.places.005
잃어버린 동굴

MI.U1.places.006
드래시산 광산

MI.U1.places.007
드래시산 광산 II

MI.U1.places.008
몬데인의 지옥문

MI.U1.places.009
부정한 구덩이

MI.U1.places.010
의심의 미궁

MI.U1.places.011
몬토르 지하 미궁

MI.U1.places.012
죽음의 각성

MI.U1.places.013
도시 브리튼

MI.U1.places.014
도시 문

MI.U1.places.015
도시 폰

MI.U1.places.016
도시 포스

MI.U1.places.017
도시 몬토르

MI.U1.places.018
도시 유

MI.U1.places.019
도시 튠

MI.U1.places.020
도시 그레이

MI.U1.places.021
바라타리아 성

MI.U1.places.022
론돌린 성

MI.U1.places.023
오지만디아스의 기둥

MI.U1.places.024
아르고 원정대의 기둥

MI.U1.places.025
전갈 굴

MI.U1.places.026
야만의 땅

MI.U1.places.027
하피의 공포

MI.U1.places.028
하피의 공포 II

MI.U1.places.029
아드바리의 굴

MI.U1.places.030
미로

MI.U1.places.031
고르곤의 굴

MI.U1.places.032
헤라클레스가 죽은 곳

MI.U1.places.033
죽은 전사의 싸움

MI.U1.places.034
도시 아널드

MI.U1.places.035
도시 린다

MI.U1.places.036
도시 헬렌

MI.U1.places.037
도시 오언

MI.U1.places.038
도시 존

MI.U1.places.039
도시 제리

MI.U1.places.040
도시 울프

MI.U1.places.041
도시 스네이크

MI.U1.places.042
올림포스 성

MI.U1.places.043
흑룡의 성

MI.U1.places.044
표지판

MI.U1.places.045
남쪽 표지판

MI.U1.places.046
쇠를 비트는 자

MI.U1.places.047
트롤 굴

MI.U1.places.048
독사의 구덩이

MI.U1.places.049
독사의 구덩이 II

MI.U1.places.050
죽음의 길드

MI.U1.places.051
종말...

MI.U1.places.052
파멸의 발소리

MI.U1.places.053
긴 죽음

MI.U1.places.054
느린 죽음

MI.U1.places.055
도시 나소

MI.U1.places.056
도시 맑은 석호

MI.U1.places.057
도시 스타우트

MI.U1.places.058
도시 건틀릿

MI.U1.places.059
도시 상상

MI.U1.places.060
도시 사색

MI.U1.places.061
도시 부

MI.U1.places.062
도시 빈곤

MI.U1.places.063
백룡의 성

MI.U1.places.064
샤미노 성

MI.U1.places.065
길 잃은 영혼의 무덤

MI.U1.places.066
동쪽 표지판

MI.U1.places.067
등뼈 분쇄자

MI.U1.places.068
공짜 죽음의 굴

MI.U1.places.069
죽은 고양이의 삶

MI.U1.places.070
죽은 고양이의 삶 II

MI.U1.places.071
섬뜩한 모험

MI.U1.places.072
두개골 분쇄자

MI.U1.places.073
죽은 자의 행진

MI.U1.places.074
파멸의 미궁

MI.U1.places.075
하데스로 가는 굴

MI.U1.places.076
도시 골랩

MI.U1.places.077
도시 덱스트론

MI.U1.places.078
도시 매직

MI.U1.places.079
도시 휠러

MI.U1.places.080
도시 불도저

MI.U1.places.081
도시 형제

MI.U1.places.082
도시 거북

MI.U1.places.083
도시 잃어버린 벗들

OUT.signs.001
현재 위치
 영토: 로드 브리티시

CAS MI.U1.places.065
       떠나서 이곳을 찾게나.

길 잃은 영혼의 무덤

      임무를 마치기 전에는
      돌아오지 말게!

CAS MI.U1.creatures.030
       가서 이 괴물을 처치하게.

젤라틴 큐브

      임무를 마치기 전에는
      돌아오지 말게!

OUT.signs.001
현재 위치
 영토: 봉건 영주들

CAS MI.U1.places.044
       떠나서 이곳을 찾게나.

표지판

      임무를 마치기 전에는
      돌아오지 말게!

CAS MI.U1.creatures.035
       가서 이 괴물을 처치하게.

시체 덩굴

      임무를 마치기 전에는
      돌아오지 말게!

OUT.signs.001
현재 위치
 영토: 미지의 어둠

CAS MI.U1.places.023
       떠나서 이곳을 찾게나.

오지만디아스의 기둥

      임무를 마치기 전에는
      돌아오지 말게!

CAS MI.U1.creatures.040
       가서 이 괴물을 처치하게.

리치

      임무를 마치기 전에는
      돌아오지 말게!

OUT.signs.001
현재 위치
 영토: 위험과 절망

CAS MI.U1.places.002
       떠나서 이곳을 찾게나.

지식의 탑

      임무를 마치기 전에는
      돌아오지 말게!

CAS MI.U1.creatures.045
       가서 이 괴물을 처치하게.

발론

      임무를 마치기 전에는
      돌아오지 말게!

OUT MI.U1.creatures.006

 공격 실패 대상: 네스 괴물!

OUT MI.U1.creatures.006

 명중 대상: 네스 괴물!

OUT MI.U1.creatures.006

 처치 대상: 네스 괴물!

OUT MI.U1.creatures.006
네스 괴물 공격! 명중! 255 피해

OUT MI.U1.creatures.007

 공격 실패 대상: 대왕오징어!

OUT MI.U1.creatures.007

 명중 대상: 대왕오징어!

OUT MI.U1.creatures.007

 처치 대상: 대왕오징어!

OUT MI.U1.creatures.007
대왕오징어 공격! 명중! 255 피해

OUT MI.U1.creatures.008

 공격 실패 대상: 용거북!

OUT MI.U1.creatures.008

 명중 대상: 용거북!

OUT MI.U1.creatures.008

 처치 대상: 용거북!

OUT MI.U1.creatures.008
용거북 공격! 명중! 255 피해

OUT MI.U1.creatures.009

 공격 실패 대상: 해적선!

OUT MI.U1.creatures.009

 명중 대상: 해적선!

OUT MI.U1.creatures.009

 처치 대상: 해적선!

OUT MI.U1.creatures.009
해적선 공격! 명중! 255 피해

OUT MI.U1.creatures.010

 공격 실패 대상: 강도!

OUT MI.U1.creatures.010

 명중 대상: 강도!

OUT MI.U1.creatures.010

 처치 대상: 강도!

OUT MI.U1.creatures.010
강도 공격! 명중! 255 피해

OUT MI.U1.creatures.011

 공격 실패 대상: 곰!

OUT MI.U1.creatures.011

 명중 대상: 곰!

OUT MI.U1.creatures.011

 처치 대상: 곰!

OUT MI.U1.creatures.011
곰 공격! 명중! 255 피해

OUT MI.U1.creatures.012

 공격 실패 대상: 숨은 궁수!

OUT MI.U1.creatures.012

 명중 대상: 숨은 궁수!

OUT MI.U1.creatures.012

 처치 대상: 숨은 궁수!

OUT MI.U1.creatures.012
숨은 궁수 공격! 명중! 255 피해

OUT MI.U1.creatures.013

 공격 실패 대상: 흑기사!

OUT MI.U1.creatures.013

 명중 대상: 흑기사!

OUT MI.U1.creatures.013

 처치 대상: 흑기사!

OUT MI.U1.creatures.013
흑기사 공격! 명중! 255 피해

OUT MI.U1.creatures.014

 공격 실패 대상: 사악한 나무 정령!

OUT MI.U1.creatures.014

 명중 대상: 사악한 나무 정령!

OUT MI.U1.creatures.014

 처치 대상: 사악한 나무 정령!

OUT MI.U1.creatures.014
사악한 나무 정령 공격! 명중! 255 피해

OUT MI.U1.creatures.015

 공격 실패 대상: 도적!

OUT MI.U1.creatures.015

 명중 대상: 도적!

OUT MI.U1.creatures.015

 처치 대상: 도적!

OUT MI.U1.creatures.015
도적 공격! 명중! 255 피해

OUT MI.U1.creatures.016

 공격 실패 대상: 오크!

OUT MI.U1.creatures.016

 명중 대상: 오크!

OUT MI.U1.creatures.016

 처치 대상: 오크!

OUT MI.U1.creatures.016
오크 공격! 명중! 255 피해

OUT MI.U1.creatures.017

 공격 실패 대상: 기사!

OUT MI.U1.creatures.017

 명중 대상: 기사!

OUT MI.U1.creatures.017

 처치 대상: 기사!

OUT MI.U1.creatures.017
기사 공격! 명중! 255 피해

OUT MI.U1.creatures.018

 공격 실패 대상: 강령술사!

OUT MI.U1.creatures.018

 명중 대상: 강령술사!

OUT MI.U1.creatures.018

 처치 대상: 강령술사!

OUT MI.U1.creatures.018
강령술사 공격! 명중! 255 피해

OUT MI.U1.creatures.019

 공격 실패 대상: 사악한 순찰자!

OUT MI.U1.creatures.019

 명중 대상: 사악한 순찰자!

OUT MI.U1.creatures.019

 처치 대상: 사악한 순찰자!

OUT MI.U1.creatures.019
사악한 순찰자 공격! 명중! 255 피해

OUT MI.U1.creatures.020

 공격 실패 대상: 떠도는 흑마법사!

OUT MI.U1.creatures.020

 명중 대상: 떠도는 흑마법사!

OUT MI.U1.creatures.020

 처치 대상: 떠도는 흑마법사!

OUT MI.U1.creatures.020
떠도는 흑마법사 공격! 명중! 255 피해

OUT MI.U1.creatures.021

 공격 실패 대상: 순찰자!

OUT MI.U1.creatures.021

 명중 대상: 순찰자!

OUT MI.U1.creatures.021

 처치 대상: 순찰자!

OUT MI.U1.creatures.021
순찰자 공격! 명중! 255 피해

DNG MI.U1.creatures.022

 공격해 온 적: 해골!
 명중... 65535 피해

DNG MI.U1.creatures.023

 공격해 온 적: 도적!
 명중... 65535 피해

DNG MI.U1.creatures.024

 공격해 온 적: 거대 쥐!
 명중... 65535 피해

DNG MI.U1.creatures.025

 공격해 온 적: 박쥐!
 명중... 65535 피해

DNG MI.U1.creatures.026

 공격해 온 적: 거대 거미!
 명중... 65535 피해

DNG MI.U1.creatures.027

 공격해 온 적: 독사!
 명중... 65535 피해

DNG MI.U1.creatures.028

 공격해 온 적: 오크!
 명중... 65535 피해

DNG MI.U1.creatures.029

 공격해 온 적: 키클롭스!
 명중... 65535 피해

DNG MI.U1.creatures.030

 공격해 온 적: 젤라틴 큐브!
 명중... 65535 피해

DNG MI.U1.creatures.031

 공격해 온 적: 에틴!
 명중... 65535 피해

DNG MI.U1.creatures.032

 공격해 온 적: 미믹!
 명중... 65535 피해

DNG MI.U1.creatures.033

 공격해 온 적: 도마뱀인간!
 명중... 65535 피해

DNG MI.U1.creatures.034

 공격해 온 적: 미노타우로스!
 명중... 65535 피해

DNG MI.U1.creatures.035

 공격해 온 적: 시체 덩굴!
 명중... 65535 피해

DNG MI.U1.creatures.036

 공격해 온 적: 휘감는 덩굴!
 명중... 65535 피해

DNG MI.U1.creatures.037

 공격해 온 적: 그렘린!
 명중... 65535 피해

DNG MI.U1.creatures.038

 공격해 온 적: 떠도는 눈!
 명중... 65535 피해

DNG MI.U1.creatures.039

 공격해 온 적: 망령!
 명중... 65535 피해

DNG MI.U1.creatures.040

 공격해 온 적: 리치!
 명중... 65535 피해

DNG MI.U1.creatures.041

 공격해 온 적: 투명 추적자!
 명중... 65535 피해

DNG MI.U1.creatures.042

 공격해 온 적: 정신 채찍꾼!
 명중... 65535 피해

DNG MI.U1.creatures.043

 공격해 온 적: 존!
 명중... 65535 피해

DNG MI.U1.creatures.044

 공격해 온 적: 악마!
 명중... 65535 피해

DNG MI.U1.creatures.045

 공격해 온 적: 발론!
 명중... 65535 피해

CAS CAS.court.006

  공주를 구했다! 그 이름은
  카산드라. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS CAS.court.007

  공주를 구했다! 그 이름은
    마샤. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS CAS.court.008

  공주를 구했다! 그 이름은
    도나. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS CAS.court.009

  공주를 구했다! 그 이름은
   멜리사. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS CAS.court.010

  공주를 구했다! 그 이름은
     베스. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS CAS.court.011

  공주를 구했다! 그 이름은
     로리. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS CAS.court.012

  공주를 구했다! 그 이름은
    줄리아. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS CAS.court.013

  공주를 구했다! 그 이름은
    다이앤. 공주가 보답으로
   생명력과 펜스, 경험치를
       각각 500씩 주었다.

   공주가 말한다. 이제 그대는
 시간 여행을 떠날 준비가 되었고
    저 멀리 북서쪽에
  시간 여행선이 있다고!

CAS.inline.94f2

 오, Abcdefghijklm! 그대가
 임무를 완수했군!

 보상으로 그대의 힘을
 255점 높여 주노라.

CAS.inline.9397

 그 보답으로 그대에게
 생명력 65535 점을 주노라!

CAS.inline.978a

 없다: 이 자물쇠에
 맞는 열쇠!

CAS.inline.978a

 없다:  열쇠!

MI.U1.inline.8552 MI.U1.vocabulary.005
a) 맨손

MI.U1.inline.8552 MI.U1.vocabulary.006
b) 단검

TWN.inline.8eec MI.U1.vocabulary.006
b) 단검

CAS.inline.9081 MI.U1.vocabulary.006
b) 단검

TWN MI.U1.vocabulary.006
b) 단검             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.007
c) 철퇴

TWN.inline.8eec MI.U1.vocabulary.007
c) 철퇴

CAS.inline.9081 MI.U1.vocabulary.007
c) 철퇴

TWN MI.U1.vocabulary.007
c) 철퇴             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.008
d) 도끼

TWN.inline.8eec MI.U1.vocabulary.008
d) 도끼

CAS.inline.9081 MI.U1.vocabulary.008
d) 도끼

TWN MI.U1.vocabulary.008
d) 도끼             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.009
e) 밧줄과 쇠못

TWN.inline.8eec MI.U1.vocabulary.009
e) 밧줄과 쇠못

CAS.inline.9081 MI.U1.vocabulary.009
e) 밧줄과 쇠못

TWN MI.U1.vocabulary.009
e) 밧줄과 쇠못         - 65535

MI.U1.inline.8552 MI.U1.vocabulary.010
f) 검

TWN.inline.8eec MI.U1.vocabulary.010
f) 검

CAS.inline.9081 MI.U1.vocabulary.010
f) 검

TWN MI.U1.vocabulary.010
f) 검              - 65535

MI.U1.inline.8552 MI.U1.vocabulary.011
g) 대검

TWN.inline.8eec MI.U1.vocabulary.011
g) 대검

CAS.inline.9081 MI.U1.vocabulary.011
g) 대검

TWN MI.U1.vocabulary.011
g) 대검             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.012
h) 활과 화살

TWN.inline.8eec MI.U1.vocabulary.012
h) 활과 화살

CAS.inline.9081 MI.U1.vocabulary.012
h) 활과 화살

TWN MI.U1.vocabulary.012
h) 활과 화살          - 65535

MI.U1.inline.8552 MI.U1.vocabulary.013
i) 부적

TWN.inline.8eec MI.U1.vocabulary.013
i) 부적

CAS.inline.9081 MI.U1.vocabulary.013
i) 부적

TWN MI.U1.vocabulary.013
i) 부적             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.014
j) 마법봉

TWN.inline.8eec MI.U1.vocabulary.014
j) 마법봉

CAS.inline.9081 MI.U1.vocabulary.014
j) 마법봉

TWN MI.U1.vocabulary.014
j) 마법봉            - 65535

MI.U1.inline.8552 MI.U1.vocabulary.015
k) 지팡이

TWN.inline.8eec MI.U1.vocabulary.015
k) 지팡이

CAS.inline.9081 MI.U1.vocabulary.015
k) 지팡이

TWN MI.U1.vocabulary.015
k) 지팡이            - 65535

MI.U1.inline.8552 MI.U1.vocabulary.016
l) 삼각종

TWN.inline.8eec MI.U1.vocabulary.016
l) 삼각종

CAS.inline.9081 MI.U1.vocabulary.016
l) 삼각종

TWN MI.U1.vocabulary.016
l) 삼각종            - 65535

MI.U1.inline.8552 MI.U1.vocabulary.017
m) 권총

TWN.inline.8eec MI.U1.vocabulary.017
m) 권총

CAS.inline.9081 MI.U1.vocabulary.017
m) 권총

TWN MI.U1.vocabulary.017
m) 권총             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.018
n) 광선검

TWN.inline.8eec MI.U1.vocabulary.018
n) 광선검

CAS.inline.9081 MI.U1.vocabulary.018
n) 광선검

TWN MI.U1.vocabulary.018
n) 광선검            - 65535

MI.U1.inline.8552 MI.U1.vocabulary.019
o) 페이저

TWN.inline.8eec MI.U1.vocabulary.019
o) 페이저

CAS.inline.9081 MI.U1.vocabulary.019
o) 페이저

TWN MI.U1.vocabulary.019
o) 페이저            - 65535

MI.U1.inline.8552 MI.U1.vocabulary.020
p) 블래스터

TWN.inline.8eec MI.U1.vocabulary.020
p) 블래스터

CAS.inline.9081 MI.U1.vocabulary.020
p) 블래스터

TWN MI.U1.vocabulary.020
p) 블래스터           - 65535

MI.U1.inline.8552 MI.U1.vocabulary.047
a) 기도

MI.U1.inline.8552 MI.U1.vocabulary.048
b) 열기

TWN MI.U1.vocabulary.048
b) 열기             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.049
c) 잠금 해제

TWN MI.U1.vocabulary.049
c) 잠금 해제          - 65535

MI.U1.inline.8552 MI.U1.vocabulary.050
d) 마법 화살

TWN MI.U1.vocabulary.050
d) 마법 화살          - 65535

MI.U1.inline.8552 MI.U1.vocabulary.051
e) 훔치기

TWN MI.U1.vocabulary.051
e) 훔치기            - 65535

MI.U1.inline.8552 MI.U1.vocabulary.052
f) 내려갈 사다리

TWN MI.U1.vocabulary.052
f) 내려갈 사다리        - 65535

MI.U1.inline.8552 MI.U1.vocabulary.053
g) 올라갈 사다리

TWN MI.U1.vocabulary.053
g) 올라갈 사다리        - 65535

MI.U1.inline.8552 MI.U1.vocabulary.054
h) 순간이동

TWN MI.U1.vocabulary.054
h) 순간이동           - 65535

MI.U1.inline.8552 MI.U1.vocabulary.055
i) 생성

TWN MI.U1.vocabulary.055
i) 생성             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.056
j) 파괴

TWN MI.U1.vocabulary.056
j) 파괴             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.057
k) 즉사

TWN MI.U1.vocabulary.057
k) 즉사             - 65535

MI.U1.inline.8552 MI.U1.vocabulary.058
a) 맨몸

MI.U1.inline.8552 MI.U1.vocabulary.059
b) 가죽 갑옷

TWN.inline.8eec MI.U1.vocabulary.059
b) 가죽 갑옷

CAS.inline.9081 MI.U1.vocabulary.059
b) 가죽 갑옷

TWN MI.U1.vocabulary.059
b) 가죽 갑옷          - 65535

MI.U1.inline.8552 MI.U1.vocabulary.060
c) 사슬 갑옷

TWN.inline.8eec MI.U1.vocabulary.060
c) 사슬 갑옷

CAS.inline.9081 MI.U1.vocabulary.060
c) 사슬 갑옷

TWN MI.U1.vocabulary.060
c) 사슬 갑옷          - 65535

MI.U1.inline.8552 MI.U1.vocabulary.061
d) 판금 갑옷

TWN.inline.8eec MI.U1.vocabulary.061
d) 판금 갑옷

CAS.inline.9081 MI.U1.vocabulary.061
d) 판금 갑옷

TWN MI.U1.vocabulary.061
d) 판금 갑옷          - 65535

MI.U1.inline.8552 MI.U1.vocabulary.062
e) 우주복

TWN.inline.8eec MI.U1.vocabulary.062
e) 우주복

CAS.inline.9081 MI.U1.vocabulary.062
e) 우주복

TWN MI.U1.vocabulary.062
e) 우주복            - 65535

MI.U1.inline.8552 MI.U1.vocabulary.063
f) 반사복

TWN.inline.8eec MI.U1.vocabulary.063
f) 반사복

CAS.inline.9081 MI.U1.vocabulary.063
f) 반사복

TWN MI.U1.vocabulary.063
f) 반사복            - 65535

OUT MI.U1.vocabulary.021
공격 무기: 맨손: 북쪽

DNG MI.U1.vocabulary.005
도적이 훔친 것: 맨손!

OUT MI.U1.vocabulary.022
공격 무기: 단검: 북쪽

DNG MI.U1.vocabulary.006
도적이 훔친 것: 단검!

OUT MI.U1.vocabulary.023
공격 무기: 철퇴: 북쪽

DNG MI.U1.vocabulary.007
도적이 훔친 것: 철퇴!

OUT MI.U1.vocabulary.024
공격 무기: 도끼: 북쪽

DNG MI.U1.vocabulary.008
도적이 훔친 것: 도끼!

OUT MI.U1.vocabulary.025
공격 무기: 밧줄: 북쪽

DNG MI.U1.vocabulary.009
도적이 훔친 것: 밧줄과 쇠못!

OUT MI.U1.vocabulary.026
공격 무기: 검: 북쪽

DNG MI.U1.vocabulary.010
도적이 훔친 것: 검!

OUT MI.U1.vocabulary.027
공격 무기: 대검: 북쪽

DNG MI.U1.vocabulary.011
도적이 훔친 것: 대검!

OUT MI.U1.vocabulary.028
공격 무기: 활: 북쪽

DNG MI.U1.vocabulary.012
도적이 훔친 것: 활과 화살!

OUT MI.U1.vocabulary.029
공격 무기: 부적: 북쪽

DNG MI.U1.vocabulary.013
도적이 훔친 것: 부적!

OUT MI.U1.vocabulary.030
공격 무기: 마법봉: 북쪽

DNG MI.U1.vocabulary.014
도적이 훔친 것: 마법봉!

OUT MI.U1.vocabulary.031
공격 무기: 지팡이: 북쪽

DNG MI.U1.vocabulary.015
도적이 훔친 것: 지팡이!

OUT MI.U1.vocabulary.032
공격 무기: 삼각종: 북쪽

DNG MI.U1.vocabulary.016
도적이 훔친 것: 삼각종!

OUT MI.U1.vocabulary.033
공격 무기: 권총: 북쪽

DNG MI.U1.vocabulary.017
도적이 훔친 것: 권총!

OUT MI.U1.vocabulary.034
공격 무기: 광선검: 북쪽

DNG MI.U1.vocabulary.018
도적이 훔친 것: 광선검!

OUT MI.U1.vocabulary.035
공격 무기: 페이저: 북쪽

DNG MI.U1.vocabulary.019
도적이 훔친 것: 페이저!

OUT MI.U1.vocabulary.036
공격 무기: 블래스터: 북쪽

DNG MI.U1.vocabulary.020
도적이 훔친 것: 블래스터!

TWN gossip 97c2
      이건 알아 두시오.
      우주여행을 할 때는 말이오!
      적어도 적 함선
      20척을 격파해야
       에이스가 된다오!

TWN gossip 983f
      이건 알아 두시오.
  공주를 구하는 자는 큰 상을 받소.
  레벨 8 에이스라면 공주가
 특별한 선물도 하나 더
      준다더군!

TWN gossip 98b3
      이건 알아 두시오.
   과거로 돌아가야 하오.

TWN gossip 98d4
      이건 알아 두시오.
      사악한 보석을
         파괴해야 하오!

TWN gossip 98fe
      이건 알아 두시오.
   호수와 연못 중에는
  강한 마력이 깃든 곳이 많소!

TWN gossip 993b
      이건 알아 두시오.
      이건 참 멋진 게임이오!

TWN gossip 9957
      이건 알아 두시오.
   천 년도 더 전에 마법사 몬데인이
 사악한 보석을 만들었소. 그 보석으로
  불멸의 몸이 되었으니 그 누구도
  이제 그를 이길 수
           없다오.

TWN gossip TWN.people.005
      이건 알아 두시오.
      경계할 사람은 술집 아가씨.

TWN gossip TWN.alternate.000
      이건 알아 두시오.
      경계할 사람은 호색한.

GEN.inline.912f
슬롯:   (6)

GEN.inline.9140
드라이브:  (2)

MI.U1.inline.8337
생명력  9999

MI.U1.inline.8337
식량   9999

MI.U1.inline.8337
경험치  9999

MI.U1.inline.8337
소지금  9999

TWN vehicles
       a) 말    - 65535

TWN vehicles
       b) 수레   - 65535

TWN vehicles
       c) 뗏목   - 65535

TWN vehicles
       d) 호위함  - 65535

TWN vehicles
       e) 비행차  - 65535

TWN vehicles
       f) 왕복선  - 65535

DNG spell 1
주문 열기
 "아페르투스!"

DNG spell 2
주문 잠금 해제
 "페쿠니아!"

DNG spell 3
주문 마법 화살
 "바스토!"

DNG spell 4
주문 훔치기
 "누도!"

DNG spell 5
주문 내려갈 사다리
 "인페루스"

DNG spell 6
주문 올라갈 사다리
 "아스켄도"

DNG spell 7
주문 순간이동
 "두키스 에두코!"

DNG spell 8
주문 생성
 "스트룩시!"

DNG spell 9
주문 파괴
 "델리오!"

DNG spell 10
주문 즉사
 "인테르피키오!"

OUT.signs.006
뗏목에는 물이 제격이다!

OUT.signs.006
호위함에는 물이 제격이다!

OUT.inline.8e0c




   안에 들어서니 구멍 네 개가 보인다.
   구멍마다 이런 표시가 있다.

             o  o  o  o
             R  G  B  W

  지금은 이 장치를 어떻게 작동하는지
  알 수 없다.

OUT.inline.8e93




   안에 들어서니 구멍 네 개가 보인다.
   구멍마다 이런 표시가 있다.

             o  o  o  o
             R  G  B  W

     이 장치를 작동하는 데 필요한
    보석을 다 모으지 못했다!

TM 9a15
몬데인의 주문: 마법 화살!


TM 9a5b
몬데인의 주문: 정신 파괴!


TM 9acd
몬데인의 주문: 초능력 충격!


SPA.inline.9771
그대에게

 새로 주어진 칭호는

 우주의 에이스!

DNG.inline.9536

 발견한 것: 65535 금화,
 9 은화, 그리고 9 동화

~~~

## MAKE.INDATA

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>MAKE.INDATA.frame.0<br> intro_frames 0 [63, 40, 217, 43]</td><td><pre>ORIGIN presents...</pre></td><td><pre>ORIGIN 제공</pre></td><td>1333 / 13</td><td>9</td></tr>
<tr><td>MAKE.INDATA.frame.1<br> intro_frames 1 [63, 40, 217, 43]</td><td><pre>...a new release of the best-selling personal computer role-playing adventure...</pre></td><td><pre>베스트셀러 컴퓨터 롤플레잉 게임<br>새로운 판으로 돌아오다...</pre></td><td>1333 / 81</td><td>17</td></tr>
<tr><td>MAKE.INDATA.frame.2<br> intro_frames 2 [63, 40, 217, 43]</td><td><pre>...Lord British’s original fantasy masterpiece...</pre></td><td><pre>로드 브리티시의 판타지 걸작<br>그 원작을 만나다...</pre></td><td>1333 / 66</td><td>15</td></tr>
<tr><td>MAKE.INDATA.frame.3<br> intro_frames 3 [63, 40, 217, 43]</td><td><pre>...from darkest dungeons, to deepest space!</pre></td><td><pre>...가장 어두운 지하 미궁에서<br>깊은 우주까지!</pre></td><td>1333 / 60</td><td>17</td></tr>
<tr><td>MAKE.INDATA.frame.4<br> intro_frames 4 [63, 40, 217, 43]</td><td><pre>Ultima I</pre></td><td><pre>울티마 I</pre></td><td>1333 / 11</td><td>5</td></tr>
<tr><td>MAKE.INDATA.logo<br> logo 0 [7, 32, 273, 63]</td><td><pre>ORIGIN SYSTEMS INC.</pre></td><td><pre>ORIGIN SYSTEMS INC.</pre></td><td>1870 / 19</td><td>19</td></tr>
</table>

## MI.U1

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>MI.U1.creatures.006<br> OUT:8c90/76d6+6 OUT:9409/76d6+6 OUT:9843/76d6+6 CAS:94df/76d6+6 DNG:8c27/76d6+6 DNG:90b1/76d6+6 DNG:938e/76d6+6 DNG:9a27/76d6+6</td><td><pre>Ness creature</pre></td><td><pre>네스 괴물</pre></td><td>13 / 13</td><td>5</td></tr>
<tr><td>MI.U1.creatures.007<br> OUT:8c90/76d6+7 OUT:9409/76d6+7 OUT:9843/76d6+7 CAS:94df/76d6+7 DNG:8c27/76d6+7 DNG:90b1/76d6+7 DNG:938e/76d6+7 DNG:9a27/76d6+7</td><td><pre>giant squid</pre></td><td><pre>대왕오징어</pre></td><td>11 / 15</td><td>5</td></tr>
<tr><td>MI.U1.creatures.008<br> OUT:8c90/76d6+8 OUT:9409/76d6+8 OUT:9843/76d6+8 CAS:94df/76d6+8 DNG:8c27/76d6+8 DNG:90b1/76d6+8 DNG:938e/76d6+8 DNG:9a27/76d6+8</td><td><pre>dragon turtle</pre></td><td><pre>용거북</pre></td><td>13 / 9</td><td>3</td></tr>
<tr><td>MI.U1.creatures.009<br> OUT:8c90/76d6+9 OUT:9409/76d6+9 OUT:9843/76d6+9 CAS:94df/76d6+9 DNG:8c27/76d6+9 DNG:90b1/76d6+9 DNG:938e/76d6+9 DNG:9a27/76d6+9</td><td><pre>pirate ship</pre></td><td><pre>해적선</pre></td><td>11 / 9</td><td>3</td></tr>
<tr><td>MI.U1.creatures.010<br> OUT:8c90/76d6+10 OUT:9409/76d6+10 OUT:9843/76d6+10 CAS:94df/76d6+10 DNG:8c27/76d6+10 DNG:90b1/76d6+10 DNG:938e/76d6+10 DNG:9a27/76d6+10</td><td><pre>hood</pre></td><td><pre>강도</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.011<br> OUT:8c90/76d6+11 OUT:9409/76d6+11 OUT:9843/76d6+11 CAS:94df/76d6+11 DNG:8c27/76d6+11 DNG:90b1/76d6+11 DNG:938e/76d6+11 DNG:9a27/76d6+11</td><td><pre>bear</pre></td><td><pre>곰</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>MI.U1.creatures.012<br> OUT:8c90/76d6+12 OUT:9409/76d6+12 OUT:9843/76d6+12 CAS:94df/76d6+12 DNG:8c27/76d6+12 DNG:90b1/76d6+12 DNG:938e/76d6+12 DNG:9a27/76d6+12</td><td><pre>hidden archer</pre></td><td><pre>숨은 궁수</pre></td><td>13 / 13</td><td>5</td></tr>
<tr><td>MI.U1.creatures.013<br> OUT:8c90/76d6+13 OUT:9409/76d6+13 OUT:9843/76d6+13 CAS:94df/76d6+13 DNG:8c27/76d6+13 DNG:90b1/76d6+13 DNG:938e/76d6+13 DNG:9a27/76d6+13</td><td><pre>dark knight</pre></td><td><pre>흑기사</pre></td><td>11 / 9</td><td>3</td></tr>
<tr><td>MI.U1.creatures.014<br> OUT:8c90/76d6+14 OUT:9409/76d6+14 OUT:9843/76d6+14 CAS:94df/76d6+14 DNG:8c27/76d6+14 DNG:90b1/76d6+14 DNG:938e/76d6+14 DNG:9a27/76d6+14</td><td><pre>evil trent</pre></td><td><pre>사악한 나무 정령</pre></td><td>10 / 23</td><td>9</td></tr>
<tr><td>MI.U1.creatures.015<br> OUT:8c90/76d6+15 OUT:9409/76d6+15 OUT:9843/76d6+15 CAS:94df/76d6+15 DNG:8c27/76d6+15 DNG:90b1/76d6+15 DNG:938e/76d6+15 DNG:9a27/76d6+15</td><td><pre>thief</pre></td><td><pre>도적</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.016<br> OUT:8c90/76d6+16 OUT:9409/76d6+16 OUT:9843/76d6+16 CAS:94df/76d6+16 DNG:8c27/76d6+16 DNG:90b1/76d6+16 DNG:938e/76d6+16 DNG:9a27/76d6+16</td><td><pre>orc</pre></td><td><pre>오크</pre></td><td>3 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.017<br> OUT:8c90/76d6+17 OUT:9409/76d6+17 OUT:9843/76d6+17 CAS:94df/76d6+17 DNG:8c27/76d6+17 DNG:90b1/76d6+17 DNG:938e/76d6+17 DNG:9a27/76d6+17</td><td><pre>knight</pre></td><td><pre>기사</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.018<br> OUT:8c90/76d6+18 OUT:9409/76d6+18 OUT:9843/76d6+18 CAS:94df/76d6+18 DNG:8c27/76d6+18 DNG:90b1/76d6+18 DNG:938e/76d6+18 DNG:9a27/76d6+18</td><td><pre>necromancer</pre></td><td><pre>강령술사</pre></td><td>11 / 12</td><td>4</td></tr>
<tr><td>MI.U1.creatures.019<br> OUT:8c90/76d6+19 OUT:9409/76d6+19 OUT:9843/76d6+19 CAS:94df/76d6+19 DNG:8c27/76d6+19 DNG:90b1/76d6+19 DNG:938e/76d6+19 DNG:9a27/76d6+19</td><td><pre>evil ranger</pre></td><td><pre>사악한 순찰자</pre></td><td>11 / 19</td><td>7</td></tr>
<tr><td>MI.U1.creatures.020<br> OUT:8c90/76d6+20 OUT:9409/76d6+20 OUT:9843/76d6+20 CAS:94df/76d6+20 DNG:8c27/76d6+20 DNG:90b1/76d6+20 DNG:938e/76d6+20 DNG:9a27/76d6+20</td><td><pre>wandering warlock</pre></td><td><pre>떠도는 흑마법사</pre></td><td>17 / 22</td><td>8</td></tr>
<tr><td>MI.U1.creatures.021<br> OUT:8c90/76d6+21 OUT:9409/76d6+21 OUT:9843/76d6+21 CAS:94df/76d6+21 DNG:8c27/76d6+21 DNG:90b1/76d6+21 DNG:938e/76d6+21 DNG:9a27/76d6+21</td><td><pre>ranger</pre></td><td><pre>순찰자</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.creatures.022<br> OUT:8c90/76d6+22 OUT:9409/76d6+22 OUT:9843/76d6+22 CAS:94df/76d6+22 DNG:8c27/76d6+22 DNG:90b1/76d6+22 DNG:938e/76d6+22 DNG:9a27/76d6+22</td><td><pre>skeleton</pre></td><td><pre>해골</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.023<br> OUT:8c90/76d6+23 OUT:9409/76d6+23 OUT:9843/76d6+23 CAS:94df/76d6+23 DNG:8c27/76d6+23 DNG:90b1/76d6+23 DNG:938e/76d6+23 DNG:9a27/76d6+23</td><td><pre>thief</pre></td><td><pre>도적</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.024<br> OUT:8c90/76d6+24 OUT:9409/76d6+24 OUT:9843/76d6+24 CAS:94df/76d6+24 DNG:8c27/76d6+24 DNG:90b1/76d6+24 DNG:938e/76d6+24 DNG:9a27/76d6+24</td><td><pre>giant rat</pre></td><td><pre>거대 쥐</pre></td><td>9 / 10</td><td>4</td></tr>
<tr><td>MI.U1.creatures.025<br> OUT:8c90/76d6+25 OUT:9409/76d6+25 OUT:9843/76d6+25 CAS:94df/76d6+25 DNG:8c27/76d6+25 DNG:90b1/76d6+25 DNG:938e/76d6+25 DNG:9a27/76d6+25</td><td><pre>bat</pre></td><td><pre>박쥐</pre></td><td>3 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.026<br> OUT:8c90/76d6+26 OUT:9409/76d6+26 OUT:9843/76d6+26 CAS:94df/76d6+26 DNG:8c27/76d6+26 DNG:90b1/76d6+26 DNG:938e/76d6+26 DNG:9a27/76d6+26</td><td><pre>giant spider</pre></td><td><pre>거대 거미</pre></td><td>12 / 13</td><td>5</td></tr>
<tr><td>MI.U1.creatures.027<br> OUT:8c90/76d6+27 OUT:9409/76d6+27 OUT:9843/76d6+27 CAS:94df/76d6+27 DNG:8c27/76d6+27 DNG:90b1/76d6+27 DNG:938e/76d6+27 DNG:9a27/76d6+27</td><td><pre>viper</pre></td><td><pre>독사</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.028<br> OUT:8c90/76d6+28 OUT:9409/76d6+28 OUT:9843/76d6+28 CAS:94df/76d6+28 DNG:8c27/76d6+28 DNG:90b1/76d6+28 DNG:938e/76d6+28 DNG:9a27/76d6+28</td><td><pre>orc</pre></td><td><pre>오크</pre></td><td>3 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.029<br> OUT:8c90/76d6+29 OUT:9409/76d6+29 OUT:9843/76d6+29 CAS:94df/76d6+29 DNG:8c27/76d6+29 DNG:90b1/76d6+29 DNG:938e/76d6+29 DNG:9a27/76d6+29</td><td><pre>cyclops</pre></td><td><pre>키클롭스</pre></td><td>7 / 12</td><td>4</td></tr>
<tr><td>MI.U1.creatures.030<br> OUT:8c90/76d6+30 OUT:9409/76d6+30 OUT:9843/76d6+30 CAS:94df/76d6+30 DNG:8c27/76d6+30 DNG:90b1/76d6+30 DNG:938e/76d6+30 DNG:9a27/76d6+30</td><td><pre>gelatinous cube</pre></td><td><pre>젤라틴 큐브</pre></td><td>15 / 16</td><td>6</td></tr>
<tr><td>MI.U1.creatures.031<br> OUT:8c90/76d6+31 OUT:9409/76d6+31 OUT:9843/76d6+31 CAS:94df/76d6+31 DNG:8c27/76d6+31 DNG:90b1/76d6+31 DNG:938e/76d6+31 DNG:9a27/76d6+31</td><td><pre>ettin</pre></td><td><pre>에틴</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.032<br> OUT:8c90/76d6+32 OUT:9409/76d6+32 OUT:9843/76d6+32 CAS:94df/76d6+32 DNG:8c27/76d6+32 DNG:90b1/76d6+32 DNG:938e/76d6+32 DNG:9a27/76d6+32</td><td><pre>mimic</pre></td><td><pre>미믹</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.033<br> OUT:8c90/76d6+33 OUT:9409/76d6+33 OUT:9843/76d6+33 CAS:94df/76d6+33 DNG:8c27/76d6+33 DNG:90b1/76d6+33 DNG:938e/76d6+33 DNG:9a27/76d6+33</td><td><pre>lizard man</pre></td><td><pre>도마뱀인간</pre></td><td>10 / 15</td><td>5</td></tr>
<tr><td>MI.U1.creatures.034<br> OUT:8c90/76d6+34 OUT:9409/76d6+34 OUT:9843/76d6+34 CAS:94df/76d6+34 DNG:8c27/76d6+34 DNG:90b1/76d6+34 DNG:938e/76d6+34 DNG:9a27/76d6+34</td><td><pre>minotaur</pre></td><td><pre>미노타우로스</pre></td><td>8 / 18</td><td>6</td></tr>
<tr><td>MI.U1.creatures.035<br> OUT:8c90/76d6+35 OUT:9409/76d6+35 OUT:9843/76d6+35 CAS:94df/76d6+35 DNG:8c27/76d6+35 DNG:90b1/76d6+35 DNG:938e/76d6+35 DNG:9a27/76d6+35</td><td><pre>carrion creeper</pre></td><td><pre>시체 덩굴</pre></td><td>15 / 13</td><td>5</td></tr>
<tr><td>MI.U1.creatures.036<br> OUT:8c90/76d6+36 OUT:9409/76d6+36 OUT:9843/76d6+36 CAS:94df/76d6+36 DNG:8c27/76d6+36 DNG:90b1/76d6+36 DNG:938e/76d6+36 DNG:9a27/76d6+36</td><td><pre>tangler</pre></td><td><pre>휘감는 덩굴</pre></td><td>7 / 16</td><td>6</td></tr>
<tr><td>MI.U1.creatures.037<br> OUT:8c90/76d6+37 OUT:9409/76d6+37 OUT:9843/76d6+37 CAS:94df/76d6+37 DNG:8c27/76d6+37 DNG:90b1/76d6+37 DNG:938e/76d6+37 DNG:9a27/76d6+37</td><td><pre>gremlin</pre></td><td><pre>그렘린</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>MI.U1.creatures.038<br> OUT:8c90/76d6+38 OUT:9409/76d6+38 OUT:9843/76d6+38 CAS:94df/76d6+38 DNG:8c27/76d6+38 DNG:90b1/76d6+38 DNG:938e/76d6+38 DNG:9a27/76d6+38</td><td><pre>wandering eyes</pre></td><td><pre>떠도는 눈</pre></td><td>14 / 13</td><td>5</td></tr>
<tr><td>MI.U1.creatures.039<br> OUT:8c90/76d6+39 OUT:9409/76d6+39 OUT:9843/76d6+39 CAS:94df/76d6+39 DNG:8c27/76d6+39 DNG:90b1/76d6+39 DNG:938e/76d6+39 DNG:9a27/76d6+39</td><td><pre>wraith</pre></td><td><pre>망령</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.040<br> OUT:8c90/76d6+40 OUT:9409/76d6+40 OUT:9843/76d6+40 CAS:94df/76d6+40 DNG:8c27/76d6+40 DNG:90b1/76d6+40 DNG:938e/76d6+40 DNG:9a27/76d6+40</td><td><pre>lich</pre></td><td><pre>리치</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.041<br> OUT:8c90/76d6+41 OUT:9409/76d6+41 OUT:9843/76d6+41 CAS:94df/76d6+41 DNG:8c27/76d6+41 DNG:90b1/76d6+41 DNG:938e/76d6+41 DNG:9a27/76d6+41</td><td><pre>invisible seeker</pre></td><td><pre>투명 추적자</pre></td><td>16 / 16</td><td>6</td></tr>
<tr><td>MI.U1.creatures.042<br> OUT:8c90/76d6+42 OUT:9409/76d6+42 OUT:9843/76d6+42 CAS:94df/76d6+42 DNG:8c27/76d6+42 DNG:90b1/76d6+42 DNG:938e/76d6+42 DNG:9a27/76d6+42</td><td><pre>mind whipper</pre></td><td><pre>정신 채찍꾼</pre></td><td>12 / 16</td><td>6</td></tr>
<tr><td>MI.U1.creatures.043<br> OUT:8c90/76d6+43 OUT:9409/76d6+43 OUT:9843/76d6+43 CAS:94df/76d6+43 DNG:8c27/76d6+43 DNG:90b1/76d6+43 DNG:938e/76d6+43 DNG:9a27/76d6+43</td><td><pre>zorn</pre></td><td><pre>존</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>MI.U1.creatures.044<br> OUT:8c90/76d6+44 OUT:9409/76d6+44 OUT:9843/76d6+44 CAS:94df/76d6+44 DNG:8c27/76d6+44 DNG:90b1/76d6+44 DNG:938e/76d6+44 DNG:9a27/76d6+44</td><td><pre>daemon</pre></td><td><pre>악마</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.045<br> OUT:8c90/76d6+45 OUT:9409/76d6+45 OUT:9843/76d6+45 CAS:94df/76d6+45 DNG:8c27/76d6+45 DNG:90b1/76d6+45 DNG:938e/76d6+45 DNG:9a27/76d6+45</td><td><pre>balron</pre></td><td><pre>발론</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.creatures.046<br> OUT:9a46/7831+0</td><td><pre>Lord British</pre></td><td><pre>로드 브리티시</pre></td><td>12 / 19</td><td>7</td></tr>
<tr><td>MI.U1.creatures.047<br> OUT:9a46/7831+1</td><td><pre>the Feudal Lords</pre></td><td><pre>봉건 영주들</pre></td><td>16 / 16</td><td>6</td></tr>
<tr><td>MI.U1.creatures.048<br> OUT:9a46/7831+2</td><td><pre>the Dark Unknown</pre></td><td><pre>미지의 어둠</pre></td><td>16 / 16</td><td>6</td></tr>
<tr><td>MI.U1.creatures.049<br> OUT:9a46/7831+3</td><td><pre>Danger and Despair</pre></td><td><pre>위험과 절망</pre></td><td>18 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.000<br> OUT:9a7d/7917+0 TWN:a1a8/7917+0 CAS:9479/7917+0 CAS:9b00/7917+0</td><td><pre>The Castle of Lord British</pre></td><td><pre>로드 브리티시 성</pre></td><td>26 / 23</td><td>9</td></tr>
<tr><td>MI.U1.places.001<br> OUT:9a7d/7917+1 TWN:a1a8/7917+1 CAS:9479/7917+1 CAS:9b00/7917+1</td><td><pre>The Castle of the Lost King</pre></td><td><pre>잃어버린 왕의 성</pre></td><td>27 / 23</td><td>9</td></tr>
<tr><td>MI.U1.places.002<br> OUT:9a7d/7917+2 TWN:a1a8/7917+2 CAS:9479/7917+2 CAS:9b00/7917+2</td><td><pre>The Tower of Knowledge</pre></td><td><pre>지식의 탑</pre></td><td>22 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.003<br> OUT:9a7d/7917+3 TWN:a1a8/7917+3 CAS:9479/7917+3 CAS:9b00/7917+3</td><td><pre>The Pillars of Protection</pre></td><td><pre>수호의 기둥</pre></td><td>25 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.004<br> OUT:9a7d/7917+4 TWN:a1a8/7917+4 CAS:9479/7917+4 CAS:9b00/7917+4</td><td><pre>The Dungeon of Perinia</pre></td><td><pre>페리니아 지하 미궁</pre></td><td>22 / 26</td><td>10</td></tr>
<tr><td>MI.U1.places.005<br> OUT:9a7d/7917+5 TWN:a1a8/7917+5 CAS:9479/7917+5 CAS:9b00/7917+5</td><td><pre>The Lost Caverns</pre></td><td><pre>잃어버린 동굴</pre></td><td>16 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.006<br> OUT:9a7d/7917+6 TWN:a1a8/7917+6 CAS:9479/7917+6 CAS:9b00/7917+6</td><td><pre>The Mines of Mt. Drash</pre></td><td><pre>드래시산 광산</pre></td><td>22 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.007<br> OUT:9a7d/7917+7 TWN:a1a8/7917+7 CAS:9479/7917+7 CAS:9b00/7917+7</td><td><pre>The Mines of Mt. Drash II</pre></td><td><pre>드래시산 광산 II</pre></td><td>25 / 22</td><td>10</td></tr>
<tr><td>MI.U1.places.008<br> OUT:9a7d/7917+8 TWN:a1a8/7917+8 CAS:9479/7917+8 CAS:9b00/7917+8</td><td><pre>Mondain&#x27;s Gate to Hell</pre></td><td><pre>몬데인의 지옥문</pre></td><td>22 / 22</td><td>8</td></tr>
<tr><td>MI.U1.places.009<br> OUT:9a7d/7917+9 TWN:a1a8/7917+9 CAS:9479/7917+9 CAS:9b00/7917+9</td><td><pre>The Unholy Hole</pre></td><td><pre>부정한 구덩이</pre></td><td>15 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.010<br> OUT:9a7d/7917+10 TWN:a1a8/7917+10 CAS:9479/7917+10 CAS:9b00/7917+10</td><td><pre>The Dungeon of Doubt</pre></td><td><pre>의심의 미궁</pre></td><td>20 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.011<br> OUT:9a7d/7917+11 TWN:a1a8/7917+11 CAS:9479/7917+11 CAS:9b00/7917+11</td><td><pre>The Dungeon of Montor</pre></td><td><pre>몬토르 지하 미궁</pre></td><td>21 / 23</td><td>9</td></tr>
<tr><td>MI.U1.places.012<br> OUT:9a7d/7917+12 TWN:a1a8/7917+12 CAS:9479/7917+12 CAS:9b00/7917+12</td><td><pre>Death&#x27;s Awakening</pre></td><td><pre>죽음의 각성</pre></td><td>17 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.013<br> OUT:9a7d/7917+13 TWN:a1a8/7917+13 CAS:9479/7917+13 CAS:9b00/7917+13</td><td><pre>Britain</pre></td><td><pre>브리튼</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>MI.U1.places.014<br> OUT:9a7d/7917+14 TWN:a1a8/7917+14 CAS:9479/7917+14 CAS:9b00/7917+14</td><td><pre>Moon</pre></td><td><pre>문</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>MI.U1.places.015<br> OUT:9a7d/7917+15 TWN:a1a8/7917+15 CAS:9479/7917+15 CAS:9b00/7917+15</td><td><pre>Fawn</pre></td><td><pre>폰</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>MI.U1.places.016<br> OUT:9a7d/7917+16 TWN:a1a8/7917+16 CAS:9479/7917+16 CAS:9b00/7917+16</td><td><pre>Paws</pre></td><td><pre>포스</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.017<br> OUT:9a7d/7917+17 TWN:a1a8/7917+17 CAS:9479/7917+17 CAS:9b00/7917+17</td><td><pre>Montor</pre></td><td><pre>몬토르</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.places.018<br> OUT:9a7d/7917+18 TWN:a1a8/7917+18 CAS:9479/7917+18 CAS:9b00/7917+18</td><td><pre>Yew</pre></td><td><pre>유</pre></td><td>3 / 3</td><td>1</td></tr>
<tr><td>MI.U1.places.019<br> OUT:9a7d/7917+19 TWN:a1a8/7917+19 CAS:9479/7917+19 CAS:9b00/7917+19</td><td><pre>Tune</pre></td><td><pre>튠</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>MI.U1.places.020<br> OUT:9a7d/7917+20 TWN:a1a8/7917+20 CAS:9479/7917+20 CAS:9b00/7917+20</td><td><pre>Grey</pre></td><td><pre>그레이</pre></td><td>4 / 9</td><td>3</td></tr>
<tr><td>MI.U1.places.021<br> OUT:9a7d/7917+21 TWN:a1a8/7917+21 CAS:9479/7917+21 CAS:9b00/7917+21</td><td><pre>The Castle Barataria</pre></td><td><pre>바라타리아 성</pre></td><td>20 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.022<br> OUT:9a7d/7917+22 TWN:a1a8/7917+22 CAS:9479/7917+22 CAS:9b00/7917+22</td><td><pre>The Castle Rondorlin</pre></td><td><pre>론돌린 성</pre></td><td>20 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.023<br> OUT:9a7d/7917+23 TWN:a1a8/7917+23 CAS:9479/7917+23 CAS:9b00/7917+23</td><td><pre>The Pillar of Ozymandias</pre></td><td><pre>오지만디아스의 기둥</pre></td><td>24 / 28</td><td>10</td></tr>
<tr><td>MI.U1.places.024<br> OUT:9a7d/7917+24 TWN:a1a8/7917+24 CAS:9479/7917+24 CAS:9b00/7917+24</td><td><pre>The Pillars of the Argonauts</pre></td><td><pre>아르고 원정대의 기둥</pre></td><td>28 / 29</td><td>11</td></tr>
<tr><td>MI.U1.places.025<br> OUT:9a7d/7917+25 TWN:a1a8/7917+25 CAS:9479/7917+25 CAS:9b00/7917+25</td><td><pre>Scorpion Hole</pre></td><td><pre>전갈 굴</pre></td><td>13 / 10</td><td>4</td></tr>
<tr><td>MI.U1.places.026<br> OUT:9a7d/7917+26 TWN:a1a8/7917+26 CAS:9479/7917+26 CAS:9b00/7917+26</td><td><pre>The Savage Place</pre></td><td><pre>야만의 땅</pre></td><td>16 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.027<br> OUT:9a7d/7917+27 TWN:a1a8/7917+27 CAS:9479/7917+27 CAS:9b00/7917+27</td><td><pre>The Horror of the Harpies</pre></td><td><pre>하피의 공포</pre></td><td>25 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.028<br> OUT:9a7d/7917+28 TWN:a1a8/7917+28 CAS:9479/7917+28 CAS:9b00/7917+28</td><td><pre>The Horror of the Harpies II</pre></td><td><pre>하피의 공포 II</pre></td><td>28 / 19</td><td>9</td></tr>
<tr><td>MI.U1.places.029<br> OUT:9a7d/7917+29 TWN:a1a8/7917+29 CAS:9479/7917+29 CAS:9b00/7917+29</td><td><pre>Advari&#x27;s Hole</pre></td><td><pre>아드바리의 굴</pre></td><td>13 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.030<br> OUT:9a7d/7917+30 TWN:a1a8/7917+30 CAS:9479/7917+30 CAS:9b00/7917+30</td><td><pre>The Labyrinth</pre></td><td><pre>미로</pre></td><td>13 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.031<br> OUT:9a7d/7917+31 TWN:a1a8/7917+31 CAS:9479/7917+31 CAS:9b00/7917+31</td><td><pre>The Gorgon&#x27;s Hole</pre></td><td><pre>고르곤의 굴</pre></td><td>17 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.032<br> OUT:9a7d/7917+32 TWN:a1a8/7917+32 CAS:9479/7917+32 CAS:9b00/7917+32</td><td><pre>Where Hercules Died</pre></td><td><pre>헤라클레스가 죽은 곳</pre></td><td>19 / 29</td><td>11</td></tr>
<tr><td>MI.U1.places.033<br> OUT:9a7d/7917+33 TWN:a1a8/7917+33 CAS:9479/7917+33 CAS:9b00/7917+33</td><td><pre>The Dead Warrior&#x27;s Fight</pre></td><td><pre>죽은 전사의 싸움</pre></td><td>24 / 23</td><td>9</td></tr>
<tr><td>MI.U1.places.034<br> OUT:9a7d/7917+34 TWN:a1a8/7917+34 CAS:9479/7917+34 CAS:9b00/7917+34</td><td><pre>Arnold</pre></td><td><pre>아널드</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.places.035<br> OUT:9a7d/7917+35 TWN:a1a8/7917+35 CAS:9479/7917+35 CAS:9b00/7917+35</td><td><pre>Linda</pre></td><td><pre>린다</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.036<br> OUT:9a7d/7917+36 TWN:a1a8/7917+36 CAS:9479/7917+36 CAS:9b00/7917+36</td><td><pre>Helen</pre></td><td><pre>헬렌</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.037<br> OUT:9a7d/7917+37 TWN:a1a8/7917+37 CAS:9479/7917+37 CAS:9b00/7917+37</td><td><pre>Owen</pre></td><td><pre>오언</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.038<br> OUT:9a7d/7917+38 TWN:a1a8/7917+38 CAS:9479/7917+38 CAS:9b00/7917+38</td><td><pre>John</pre></td><td><pre>존</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>MI.U1.places.039<br> OUT:9a7d/7917+39 TWN:a1a8/7917+39 CAS:9479/7917+39 CAS:9b00/7917+39</td><td><pre>Gerry</pre></td><td><pre>제리</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.040<br> OUT:9a7d/7917+40 TWN:a1a8/7917+40 CAS:9479/7917+40 CAS:9b00/7917+40</td><td><pre>Wolf</pre></td><td><pre>울프</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.041<br> OUT:9a7d/7917+41 TWN:a1a8/7917+41 CAS:9479/7917+41 CAS:9b00/7917+41</td><td><pre>The Snake</pre></td><td><pre>스네이크</pre></td><td>9 / 12</td><td>4</td></tr>
<tr><td>MI.U1.places.042<br> OUT:9a7d/7917+42 TWN:a1a8/7917+42 CAS:9479/7917+42 CAS:9b00/7917+42</td><td><pre>The Castle of Olympus</pre></td><td><pre>올림포스 성</pre></td><td>21 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.043<br> OUT:9a7d/7917+43 TWN:a1a8/7917+43 CAS:9479/7917+43 CAS:9b00/7917+43</td><td><pre>The Black Dragon&#x27;s Castle</pre></td><td><pre>흑룡의 성</pre></td><td>25 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.044<br> OUT:9a7d/7917+44 TWN:a1a8/7917+44 CAS:9479/7917+44 CAS:9b00/7917+44</td><td><pre>The Sign Post</pre></td><td><pre>표지판</pre></td><td>13 / 9</td><td>3</td></tr>
<tr><td>MI.U1.places.045<br> OUT:9a7d/7917+45 TWN:a1a8/7917+45 CAS:9479/7917+45 CAS:9b00/7917+45</td><td><pre>The Southern Sign Post</pre></td><td><pre>남쪽 표지판</pre></td><td>22 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.046<br> OUT:9a7d/7917+46 TWN:a1a8/7917+46 CAS:9479/7917+46 CAS:9b00/7917+46</td><td><pre>The Metal Twister</pre></td><td><pre>쇠를 비트는 자</pre></td><td>17 / 20</td><td>8</td></tr>
<tr><td>MI.U1.places.047<br> OUT:9a7d/7917+47 TWN:a1a8/7917+47 CAS:9479/7917+47 CAS:9b00/7917+47</td><td><pre>The Troll&#x27;s Hole</pre></td><td><pre>트롤 굴</pre></td><td>16 / 10</td><td>4</td></tr>
<tr><td>MI.U1.places.048<br> OUT:9a7d/7917+48 TWN:a1a8/7917+48 CAS:9479/7917+48 CAS:9b00/7917+48</td><td><pre>The Viper&#x27;s Pit</pre></td><td><pre>독사의 구덩이</pre></td><td>15 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.049<br> OUT:9a7d/7917+49 TWN:a1a8/7917+49 CAS:9479/7917+49 CAS:9b00/7917+49</td><td><pre>The Viper&#x27;s Pit II</pre></td><td><pre>독사의 구덩이 II</pre></td><td>18 / 22</td><td>10</td></tr>
<tr><td>MI.U1.places.050<br> OUT:9a7d/7917+50 TWN:a1a8/7917+50 CAS:9479/7917+50 CAS:9b00/7917+50</td><td><pre>The Guild of Death</pre></td><td><pre>죽음의 길드</pre></td><td>18 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.051<br> OUT:9a7d/7917+51 TWN:a1a8/7917+51 CAS:9479/7917+51 CAS:9b00/7917+51</td><td><pre>The End...</pre></td><td><pre>종말...</pre></td><td>10 / 9</td><td>5</td></tr>
<tr><td>MI.U1.places.052<br> OUT:9a7d/7917+52 TWN:a1a8/7917+52 CAS:9479/7917+52 CAS:9b00/7917+52</td><td><pre>The Tramp of Doom</pre></td><td><pre>파멸의 발소리</pre></td><td>17 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.053<br> OUT:9a7d/7917+53 TWN:a1a8/7917+53 CAS:9479/7917+53 CAS:9b00/7917+53</td><td><pre>The Long Death</pre></td><td><pre>긴 죽음</pre></td><td>14 / 10</td><td>4</td></tr>
<tr><td>MI.U1.places.054<br> OUT:9a7d/7917+54 TWN:a1a8/7917+54 CAS:9479/7917+54 CAS:9b00/7917+54</td><td><pre>The Slow Death</pre></td><td><pre>느린 죽음</pre></td><td>14 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.055<br> OUT:9a7d/7917+55 TWN:a1a8/7917+55 CAS:9479/7917+55 CAS:9b00/7917+55</td><td><pre>Nassau</pre></td><td><pre>나소</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.056<br> OUT:9a7d/7917+56 TWN:a1a8/7917+56 CAS:9479/7917+56 CAS:9b00/7917+56</td><td><pre>Clear Lagoon</pre></td><td><pre>맑은 석호</pre></td><td>12 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.057<br> OUT:9a7d/7917+57 TWN:a1a8/7917+57 CAS:9479/7917+57 CAS:9b00/7917+57</td><td><pre>Stout</pre></td><td><pre>스타우트</pre></td><td>5 / 12</td><td>4</td></tr>
<tr><td>MI.U1.places.058<br> OUT:9a7d/7917+58 TWN:a1a8/7917+58 CAS:9479/7917+58 CAS:9b00/7917+58</td><td><pre>Gauntlet</pre></td><td><pre>건틀릿</pre></td><td>8 / 9</td><td>3</td></tr>
<tr><td>MI.U1.places.059<br> OUT:9a7d/7917+59 TWN:a1a8/7917+59 CAS:9479/7917+59 CAS:9b00/7917+59</td><td><pre>Imagination</pre></td><td><pre>상상</pre></td><td>11 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.060<br> OUT:9a7d/7917+60 TWN:a1a8/7917+60 CAS:9479/7917+60 CAS:9b00/7917+60</td><td><pre>Ponder</pre></td><td><pre>사색</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.061<br> OUT:9a7d/7917+61 TWN:a1a8/7917+61 CAS:9479/7917+61 CAS:9b00/7917+61</td><td><pre>Wealth</pre></td><td><pre>부</pre></td><td>6 / 3</td><td>1</td></tr>
<tr><td>MI.U1.places.062<br> OUT:9a7d/7917+62 TWN:a1a8/7917+62 CAS:9479/7917+62 CAS:9b00/7917+62</td><td><pre>Poor</pre></td><td><pre>빈곤</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.063<br> OUT:9a7d/7917+63 TWN:a1a8/7917+63 CAS:9479/7917+63 CAS:9b00/7917+63</td><td><pre>The White Dragon&#x27;s Castle</pre></td><td><pre>백룡의 성</pre></td><td>25 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.064<br> OUT:9a7d/7917+64 TWN:a1a8/7917+64 CAS:9479/7917+64 CAS:9b00/7917+64</td><td><pre>The Castle of Shamino</pre></td><td><pre>샤미노 성</pre></td><td>21 / 13</td><td>5</td></tr>
<tr><td>MI.U1.places.065<br> OUT:9a7d/7917+65 TWN:a1a8/7917+65 CAS:9479/7917+65 CAS:9b00/7917+65</td><td><pre>The Grave of the Lost Soul</pre></td><td><pre>길 잃은 영혼의 무덤</pre></td><td>26 / 27</td><td>11</td></tr>
<tr><td>MI.U1.places.066<br> OUT:9a7d/7917+66 TWN:a1a8/7917+66 CAS:9479/7917+66 CAS:9b00/7917+66</td><td><pre>Eastern Sign Post</pre></td><td><pre>동쪽 표지판</pre></td><td>17 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.067<br> OUT:9a7d/7917+67 TWN:a1a8/7917+67 CAS:9479/7917+67 CAS:9b00/7917+67</td><td><pre>Spine Breaker</pre></td><td><pre>등뼈 분쇄자</pre></td><td>13 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.068<br> OUT:9a7d/7917+68 TWN:a1a8/7917+68 CAS:9479/7917+68 CAS:9b00/7917+68</td><td><pre>Free Death Hole</pre></td><td><pre>공짜 죽음의 굴</pre></td><td>15 / 20</td><td>8</td></tr>
<tr><td>MI.U1.places.069<br> OUT:9a7d/7917+69 TWN:a1a8/7917+69 CAS:9479/7917+69 CAS:9b00/7917+69</td><td><pre>The Dead Cat&#x27;s Life</pre></td><td><pre>죽은 고양이의 삶</pre></td><td>19 / 23</td><td>9</td></tr>
<tr><td>MI.U1.places.070<br> OUT:9a7d/7917+70 TWN:a1a8/7917+70 CAS:9479/7917+70 CAS:9b00/7917+70</td><td><pre>The Dead Cat&#x27;s Life II</pre></td><td><pre>죽은 고양이의 삶 II</pre></td><td>22 / 26</td><td>12</td></tr>
<tr><td>MI.U1.places.071<br> OUT:9a7d/7917+71 TWN:a1a8/7917+71 CAS:9479/7917+71 CAS:9b00/7917+71</td><td><pre>The Morbid Adventure</pre></td><td><pre>섬뜩한 모험</pre></td><td>20 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.072<br> OUT:9a7d/7917+72 TWN:a1a8/7917+72 CAS:9479/7917+72 CAS:9b00/7917+72</td><td><pre>The Skull Smasher</pre></td><td><pre>두개골 분쇄자</pre></td><td>17 / 19</td><td>7</td></tr>
<tr><td>MI.U1.places.073<br> OUT:9a7d/7917+73 TWN:a1a8/7917+73 CAS:9479/7917+73 CAS:9b00/7917+73</td><td><pre>Dead Man&#x27;s Walk</pre></td><td><pre>죽은 자의 행진</pre></td><td>15 / 20</td><td>8</td></tr>
<tr><td>MI.U1.places.074<br> OUT:9a7d/7917+74 TWN:a1a8/7917+74 CAS:9479/7917+74 CAS:9b00/7917+74</td><td><pre>The Dungeon of Doom</pre></td><td><pre>파멸의 미궁</pre></td><td>19 / 16</td><td>6</td></tr>
<tr><td>MI.U1.places.075<br> OUT:9a7d/7917+75 TWN:a1a8/7917+75 CAS:9479/7917+75 CAS:9b00/7917+75</td><td><pre>Hole to Hades</pre></td><td><pre>하데스로 가는 굴</pre></td><td>13 / 23</td><td>9</td></tr>
<tr><td>MI.U1.places.076<br> OUT:9a7d/7917+76 TWN:a1a8/7917+76 CAS:9479/7917+76 CAS:9b00/7917+76</td><td><pre>Gorlab</pre></td><td><pre>골랩</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.077<br> OUT:9a7d/7917+77 TWN:a1a8/7917+77 CAS:9479/7917+77 CAS:9b00/7917+77</td><td><pre>Dextron</pre></td><td><pre>덱스트론</pre></td><td>7 / 12</td><td>4</td></tr>
<tr><td>MI.U1.places.078<br> OUT:9a7d/7917+78 TWN:a1a8/7917+78 CAS:9479/7917+78 CAS:9b00/7917+78</td><td><pre>Magic</pre></td><td><pre>매직</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.079<br> OUT:9a7d/7917+79 TWN:a1a8/7917+79 CAS:9479/7917+79 CAS:9b00/7917+79</td><td><pre>Wheeler</pre></td><td><pre>휠러</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.080<br> OUT:9a7d/7917+80 TWN:a1a8/7917+80 CAS:9479/7917+80 CAS:9b00/7917+80</td><td><pre>Bulldozer</pre></td><td><pre>불도저</pre></td><td>9 / 9</td><td>3</td></tr>
<tr><td>MI.U1.places.081<br> OUT:9a7d/7917+81 TWN:a1a8/7917+81 CAS:9479/7917+81 CAS:9b00/7917+81</td><td><pre>The Brother</pre></td><td><pre>형제</pre></td><td>11 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.082<br> OUT:9a7d/7917+82 TWN:a1a8/7917+82 CAS:9479/7917+82 CAS:9b00/7917+82</td><td><pre>The Turtle</pre></td><td><pre>거북</pre></td><td>10 / 6</td><td>2</td></tr>
<tr><td>MI.U1.places.083<br> OUT:9a7d/7917+83 TWN:a1a8/7917+83 CAS:9479/7917+83 CAS:9b00/7917+83</td><td><pre>Lost Friends</pre></td><td><pre>잃어버린 벗들</pre></td><td>12 / 19</td><td>7</td></tr>
<tr><td>MI.U1.vocabulary.000<br> GEN:8cf2/73af+0 MI.U1:8615/73af+0</td><td><pre>lizard</pre></td><td><pre>도마뱀인간</pre></td><td>6 / 15</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.001<br> GEN:8cf2/73af+1 MI.U1:8615/73af+1</td><td><pre>human</pre></td><td><pre>인간</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.002<br> GEN:8cf2/73af+2 MI.U1:8615/73af+2</td><td><pre>elf</pre></td><td><pre>엘프</pre></td><td>3 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.003<br> GEN:8cf2/73af+3 MI.U1:8615/73af+3</td><td><pre>dwarf</pre></td><td><pre>드워프</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.004<br> GEN:8cf2/73af+4 MI.U1:8615/73af+4</td><td><pre>bobbit</pre></td><td><pre>보빗</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.005<br> OUT:91cb/73c8+0 TWN:8dfa/73c8+0 TWN:908d/73c8+0 TWN:93f4/73c8+0 TWN:945d/73c8+0 TWN:94a7/73c8+0 TWN:957c/73c8+0 CAS:8fa6/73c8+0 CAS:9276/73c8+0 DNG:9b89/73c8+0 MI.U1:84a9/73c8+0 MI.U1:8742/73c8+0</td><td><pre>hands</pre></td><td><pre>맨손</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.006<br> OUT:91cb/73c8+1 TWN:8dfa/73c8+1 TWN:908d/73c8+1 TWN:93f4/73c8+1 TWN:945d/73c8+1 TWN:94a7/73c8+1 TWN:957c/73c8+1 CAS:8fa6/73c8+1 CAS:9276/73c8+1 DNG:9b89/73c8+1 MI.U1:84a9/73c8+1 MI.U1:8742/73c8+1</td><td><pre>dagger</pre></td><td><pre>단검</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.007<br> OUT:91cb/73c8+2 TWN:8dfa/73c8+2 TWN:908d/73c8+2 TWN:93f4/73c8+2 TWN:945d/73c8+2 TWN:94a7/73c8+2 TWN:957c/73c8+2 CAS:8fa6/73c8+2 CAS:9276/73c8+2 DNG:9b89/73c8+2 MI.U1:84a9/73c8+2 MI.U1:8742/73c8+2</td><td><pre>mace</pre></td><td><pre>철퇴</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.008<br> OUT:91cb/73c8+3 TWN:8dfa/73c8+3 TWN:908d/73c8+3 TWN:93f4/73c8+3 TWN:945d/73c8+3 TWN:94a7/73c8+3 TWN:957c/73c8+3 CAS:8fa6/73c8+3 CAS:9276/73c8+3 DNG:9b89/73c8+3 MI.U1:84a9/73c8+3 MI.U1:8742/73c8+3</td><td><pre>axe</pre></td><td><pre>도끼</pre></td><td>3 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.009<br> OUT:91cb/73c8+4 TWN:8dfa/73c8+4 TWN:908d/73c8+4 TWN:93f4/73c8+4 TWN:945d/73c8+4 TWN:94a7/73c8+4 TWN:957c/73c8+4 CAS:8fa6/73c8+4 CAS:9276/73c8+4 DNG:9b89/73c8+4 MI.U1:84a9/73c8+4 MI.U1:8742/73c8+4</td><td><pre>rope &amp; spikes</pre></td><td><pre>밧줄과 쇠못</pre></td><td>13 / 16</td><td>6</td></tr>
<tr><td>MI.U1.vocabulary.010<br> OUT:91cb/73c8+5 TWN:8dfa/73c8+5 TWN:908d/73c8+5 TWN:93f4/73c8+5 TWN:945d/73c8+5 TWN:94a7/73c8+5 TWN:957c/73c8+5 CAS:8fa6/73c8+5 CAS:9276/73c8+5 DNG:9b89/73c8+5 MI.U1:84a9/73c8+5 MI.U1:8742/73c8+5</td><td><pre>sword</pre></td><td><pre>검</pre></td><td>5 / 3</td><td>1</td></tr>
<tr><td>MI.U1.vocabulary.011<br> OUT:91cb/73c8+6 TWN:8dfa/73c8+6 TWN:908d/73c8+6 TWN:93f4/73c8+6 TWN:945d/73c8+6 TWN:94a7/73c8+6 TWN:957c/73c8+6 CAS:8fa6/73c8+6 CAS:9276/73c8+6 DNG:9b89/73c8+6 MI.U1:84a9/73c8+6 MI.U1:8742/73c8+6</td><td><pre>great sword</pre></td><td><pre>대검</pre></td><td>11 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.012<br> OUT:91cb/73c8+7 TWN:8dfa/73c8+7 TWN:908d/73c8+7 TWN:93f4/73c8+7 TWN:945d/73c8+7 TWN:94a7/73c8+7 TWN:957c/73c8+7 CAS:8fa6/73c8+7 CAS:9276/73c8+7 DNG:9b89/73c8+7 MI.U1:84a9/73c8+7 MI.U1:8742/73c8+7</td><td><pre>bow &amp; arrows</pre></td><td><pre>활과 화살</pre></td><td>12 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.013<br> OUT:91cb/73c8+8 TWN:8dfa/73c8+8 TWN:908d/73c8+8 TWN:93f4/73c8+8 TWN:945d/73c8+8 TWN:94a7/73c8+8 TWN:957c/73c8+8 CAS:8fa6/73c8+8 CAS:9276/73c8+8 DNG:9b89/73c8+8 MI.U1:84a9/73c8+8 MI.U1:8742/73c8+8</td><td><pre>amulet</pre></td><td><pre>부적</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.014<br> OUT:91cb/73c8+9 TWN:8dfa/73c8+9 TWN:908d/73c8+9 TWN:93f4/73c8+9 TWN:945d/73c8+9 TWN:94a7/73c8+9 TWN:957c/73c8+9 CAS:8fa6/73c8+9 CAS:9276/73c8+9 DNG:9b89/73c8+9 MI.U1:84a9/73c8+9 MI.U1:8742/73c8+9</td><td><pre>wand</pre></td><td><pre>마법봉</pre></td><td>4 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.015<br> OUT:91cb/73c8+10 TWN:8dfa/73c8+10 TWN:908d/73c8+10 TWN:93f4/73c8+10 TWN:945d/73c8+10 TWN:94a7/73c8+10 TWN:957c/73c8+10 CAS:8fa6/73c8+10 CAS:9276/73c8+10 DNG:9b89/73c8+10 MI.U1:84a9/73c8+10 MI.U1:8742/73c8+10</td><td><pre>staff</pre></td><td><pre>지팡이</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.016<br> OUT:91cb/73c8+11 TWN:8dfa/73c8+11 TWN:908d/73c8+11 TWN:93f4/73c8+11 TWN:945d/73c8+11 TWN:94a7/73c8+11 TWN:957c/73c8+11 CAS:8fa6/73c8+11 CAS:9276/73c8+11 DNG:9b89/73c8+11 MI.U1:84a9/73c8+11 MI.U1:8742/73c8+11</td><td><pre>triangle</pre></td><td><pre>삼각종</pre></td><td>8 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.017<br> OUT:91cb/73c8+12 TWN:8dfa/73c8+12 TWN:908d/73c8+12 TWN:93f4/73c8+12 TWN:945d/73c8+12 TWN:94a7/73c8+12 TWN:957c/73c8+12 CAS:8fa6/73c8+12 CAS:9276/73c8+12 DNG:9b89/73c8+12 MI.U1:84a9/73c8+12 MI.U1:8742/73c8+12</td><td><pre>pistol</pre></td><td><pre>권총</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.018<br> OUT:91cb/73c8+13 TWN:8dfa/73c8+13 TWN:908d/73c8+13 TWN:93f4/73c8+13 TWN:945d/73c8+13 TWN:94a7/73c8+13 TWN:957c/73c8+13 CAS:8fa6/73c8+13 CAS:9276/73c8+13 DNG:9b89/73c8+13 MI.U1:84a9/73c8+13 MI.U1:8742/73c8+13</td><td><pre>light sword</pre></td><td><pre>광선검</pre></td><td>11 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.019<br> OUT:91cb/73c8+14 TWN:8dfa/73c8+14 TWN:908d/73c8+14 TWN:93f4/73c8+14 TWN:945d/73c8+14 TWN:94a7/73c8+14 TWN:957c/73c8+14 CAS:8fa6/73c8+14 CAS:9276/73c8+14 DNG:9b89/73c8+14 MI.U1:84a9/73c8+14 MI.U1:8742/73c8+14</td><td><pre>phazor</pre></td><td><pre>페이저</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.020<br> OUT:91cb/73c8+15 TWN:8dfa/73c8+15 TWN:908d/73c8+15 TWN:93f4/73c8+15 TWN:945d/73c8+15 TWN:94a7/73c8+15 TWN:957c/73c8+15 CAS:8fa6/73c8+15 CAS:9276/73c8+15 DNG:9b89/73c8+15 MI.U1:84a9/73c8+15 MI.U1:8742/73c8+15</td><td><pre>blaster</pre></td><td><pre>블래스터</pre></td><td>7 / 12</td><td>4</td></tr>
<tr><td>MI.U1.vocabulary.021<br> OUT:8b42/7438+0 TWN:8b07/7438+0 CAS:8c62/7438+0 DNG:8fa2/7438+0 TM:8ef0/7438+0</td><td><pre>hands</pre></td><td><pre>맨손</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.022<br> OUT:8b42/7438+1 TWN:8b07/7438+1 CAS:8c62/7438+1 DNG:8fa2/7438+1 TM:8ef0/7438+1</td><td><pre>dagger</pre></td><td><pre>단검</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.023<br> OUT:8b42/7438+2 TWN:8b07/7438+2 CAS:8c62/7438+2 DNG:8fa2/7438+2 TM:8ef0/7438+2</td><td><pre>mace</pre></td><td><pre>철퇴</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.024<br> OUT:8b42/7438+3 TWN:8b07/7438+3 CAS:8c62/7438+3 DNG:8fa2/7438+3 TM:8ef0/7438+3</td><td><pre>axe</pre></td><td><pre>도끼</pre></td><td>3 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.025<br> OUT:8b42/7438+4 TWN:8b07/7438+4 CAS:8c62/7438+4 DNG:8fa2/7438+4 TM:8ef0/7438+4</td><td><pre>rope</pre></td><td><pre>밧줄</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.026<br> OUT:8b42/7438+5 TWN:8b07/7438+5 CAS:8c62/7438+5 DNG:8fa2/7438+5 TM:8ef0/7438+5</td><td><pre>sword</pre></td><td><pre>검</pre></td><td>5 / 3</td><td>1</td></tr>
<tr><td>MI.U1.vocabulary.027<br> OUT:8b42/7438+6 TWN:8b07/7438+6 CAS:8c62/7438+6 DNG:8fa2/7438+6 TM:8ef0/7438+6</td><td><pre>g sword</pre></td><td><pre>대검</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.028<br> OUT:8b42/7438+7 TWN:8b07/7438+7 CAS:8c62/7438+7 DNG:8fa2/7438+7 TM:8ef0/7438+7</td><td><pre>bow</pre></td><td><pre>활</pre></td><td>3 / 3</td><td>1</td></tr>
<tr><td>MI.U1.vocabulary.029<br> OUT:8b42/7438+8 TWN:8b07/7438+8 CAS:8c62/7438+8 DNG:8fa2/7438+8 TM:8ef0/7438+8</td><td><pre>amulet</pre></td><td><pre>부적</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.030<br> OUT:8b42/7438+9 TWN:8b07/7438+9 CAS:8c62/7438+9 DNG:8fa2/7438+9 TM:8ef0/7438+9</td><td><pre>wand</pre></td><td><pre>마법봉</pre></td><td>4 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.031<br> OUT:8b42/7438+10 TWN:8b07/7438+10 CAS:8c62/7438+10 DNG:8fa2/7438+10 TM:8ef0/7438+10</td><td><pre>staff</pre></td><td><pre>지팡이</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.032<br> OUT:8b42/7438+11 TWN:8b07/7438+11 CAS:8c62/7438+11 DNG:8fa2/7438+11 TM:8ef0/7438+11</td><td><pre>triangle</pre></td><td><pre>삼각종</pre></td><td>8 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.033<br> OUT:8b42/7438+12 TWN:8b07/7438+12 CAS:8c62/7438+12 DNG:8fa2/7438+12 TM:8ef0/7438+12</td><td><pre>pistol</pre></td><td><pre>권총</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.034<br> OUT:8b42/7438+13 TWN:8b07/7438+13 CAS:8c62/7438+13 DNG:8fa2/7438+13 TM:8ef0/7438+13</td><td><pre>l sword</pre></td><td><pre>광선검</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.035<br> OUT:8b42/7438+14 TWN:8b07/7438+14 CAS:8c62/7438+14 DNG:8fa2/7438+14 TM:8ef0/7438+14</td><td><pre>phazor</pre></td><td><pre>페이저</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.036<br> OUT:8b42/7438+15 TWN:8b07/7438+15 CAS:8c62/7438+15 DNG:8fa2/7438+15 TM:8ef0/7438+15</td><td><pre>blaster</pre></td><td><pre>블래스터</pre></td><td>7 / 12</td><td>4</td></tr>
<tr><td>MI.U1.vocabulary.037<br> GEN:900d/748e+0 OUT:922d/748e+0 MI.U1:863f/748e+0</td><td><pre>Hit points</pre></td><td><pre>생명력</pre></td><td>10 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.038<br> GEN:900d/748e+1 OUT:922d/748e+1 MI.U1:863f/748e+1</td><td><pre>Strength</pre></td><td><pre>힘</pre></td><td>8 / 3</td><td>1</td></tr>
<tr><td>MI.U1.vocabulary.039<br> GEN:900d/748e+2 OUT:922d/748e+2 MI.U1:863f/748e+2</td><td><pre>Agility</pre></td><td><pre>민첩성</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.040<br> GEN:900d/748e+3 OUT:922d/748e+3 MI.U1:863f/748e+3</td><td><pre>Stamina</pre></td><td><pre>지구력</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.041<br> GEN:900d/748e+4 OUT:922d/748e+4 MI.U1:863f/748e+4</td><td><pre>Charisma</pre></td><td><pre>매력</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.042<br> GEN:900d/748e+5 OUT:922d/748e+5 MI.U1:863f/748e+5</td><td><pre>Wisdom</pre></td><td><pre>지혜</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.043<br> GEN:900d/748e+6 OUT:922d/748e+6 MI.U1:863f/748e+6</td><td><pre>Intelligence</pre></td><td><pre>지능</pre></td><td>12 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.044<br> GEN:900d/748e+7 OUT:922d/748e+7 MI.U1:863f/748e+7</td><td><pre>Gold</pre></td><td><pre>금</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>MI.U1.vocabulary.045<br> GEN:900d/748e+8 OUT:922d/748e+8 MI.U1:863f/748e+8</td><td><pre>Race</pre></td><td><pre>종족</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.046<br> GEN:900d/748e+9 OUT:922d/748e+9 MI.U1:863f/748e+9</td><td><pre>Type</pre></td><td><pre>직업</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.047<br> TWN:95c2/74d4+0 TWN:964d/74d4+0 DNG:90f9/74d4+0 MI.U1:83c2/74d4+0 MI.U1:849a/74d4+0 MI.U1:875d/74d4+0</td><td><pre>Prayer</pre></td><td><pre>기도</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.048<br> TWN:95c2/74d4+1 TWN:964d/74d4+1 DNG:90f9/74d4+1 MI.U1:83c2/74d4+1 MI.U1:849a/74d4+1 MI.U1:875d/74d4+1</td><td><pre>Open</pre></td><td><pre>열기</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.049<br> TWN:95c2/74d4+2 TWN:964d/74d4+2 DNG:90f9/74d4+2 MI.U1:83c2/74d4+2 MI.U1:849a/74d4+2 MI.U1:875d/74d4+2</td><td><pre>Unlock</pre></td><td><pre>잠금 해제</pre></td><td>6 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.050<br> TWN:95c2/74d4+3 TWN:964d/74d4+3 DNG:90f9/74d4+3 MI.U1:83c2/74d4+3 MI.U1:849a/74d4+3 MI.U1:875d/74d4+3</td><td><pre>Magic Missile</pre></td><td><pre>마법 화살</pre></td><td>13 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.051<br> TWN:95c2/74d4+4 TWN:964d/74d4+4 DNG:90f9/74d4+4 MI.U1:83c2/74d4+4 MI.U1:849a/74d4+4 MI.U1:875d/74d4+4</td><td><pre>Steal</pre></td><td><pre>훔치기</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.052<br> TWN:95c2/74d4+5 TWN:964d/74d4+5 DNG:90f9/74d4+5 MI.U1:83c2/74d4+5 MI.U1:849a/74d4+5 MI.U1:875d/74d4+5</td><td><pre>Ladder Down</pre></td><td><pre>내려갈 사다리</pre></td><td>11 / 19</td><td>7</td></tr>
<tr><td>MI.U1.vocabulary.053<br> TWN:95c2/74d4+6 TWN:964d/74d4+6 DNG:90f9/74d4+6 MI.U1:83c2/74d4+6 MI.U1:849a/74d4+6 MI.U1:875d/74d4+6</td><td><pre>Ladder Up</pre></td><td><pre>올라갈 사다리</pre></td><td>9 / 19</td><td>7</td></tr>
<tr><td>MI.U1.vocabulary.054<br> TWN:95c2/74d4+7 TWN:964d/74d4+7 DNG:90f9/74d4+7 MI.U1:83c2/74d4+7 MI.U1:849a/74d4+7 MI.U1:875d/74d4+7</td><td><pre>Blink</pre></td><td><pre>순간이동</pre></td><td>5 / 12</td><td>4</td></tr>
<tr><td>MI.U1.vocabulary.055<br> TWN:95c2/74d4+8 TWN:964d/74d4+8 DNG:90f9/74d4+8 MI.U1:83c2/74d4+8 MI.U1:849a/74d4+8 MI.U1:875d/74d4+8</td><td><pre>Create</pre></td><td><pre>생성</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.056<br> TWN:95c2/74d4+9 TWN:964d/74d4+9 DNG:90f9/74d4+9 MI.U1:83c2/74d4+9 MI.U1:849a/74d4+9 MI.U1:875d/74d4+9</td><td><pre>Destroy</pre></td><td><pre>파괴</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.057<br> TWN:95c2/74d4+10 TWN:964d/74d4+10 DNG:90f9/74d4+10 MI.U1:83c2/74d4+10 MI.U1:849a/74d4+10 MI.U1:875d/74d4+10</td><td><pre>Kill</pre></td><td><pre>즉사</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.058<br> TWN:8e15/7520+0 TWN:9015/7520+0 TWN:91a8/7520+0 TWN:922e/7520+0 TWN:9c86/7520+0 TWN:9d54/7520+0 CAS:8fc1/7520+0 CAS:91fe/7520+0 MI.U1:84b8/7520+0 MI.U1:86f4/7520+0</td><td><pre>skin</pre></td><td><pre>맨몸</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.059<br> TWN:8e15/7520+1 TWN:9015/7520+1 TWN:91a8/7520+1 TWN:922e/7520+1 TWN:9c86/7520+1 TWN:9d54/7520+1 CAS:8fc1/7520+1 CAS:91fe/7520+1 MI.U1:84b8/7520+1 MI.U1:86f4/7520+1</td><td><pre>leather armour</pre></td><td><pre>가죽 갑옷</pre></td><td>14 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.060<br> TWN:8e15/7520+2 TWN:9015/7520+2 TWN:91a8/7520+2 TWN:922e/7520+2 TWN:9c86/7520+2 TWN:9d54/7520+2 CAS:8fc1/7520+2 CAS:91fe/7520+2 MI.U1:84b8/7520+2 MI.U1:86f4/7520+2</td><td><pre>chain mail</pre></td><td><pre>사슬 갑옷</pre></td><td>10 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.061<br> TWN:8e15/7520+3 TWN:9015/7520+3 TWN:91a8/7520+3 TWN:922e/7520+3 TWN:9c86/7520+3 TWN:9d54/7520+3 CAS:8fc1/7520+3 CAS:91fe/7520+3 MI.U1:84b8/7520+3 MI.U1:86f4/7520+3</td><td><pre>plate mail</pre></td><td><pre>판금 갑옷</pre></td><td>10 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.062<br> TWN:8e15/7520+4 TWN:9015/7520+4 TWN:91a8/7520+4 TWN:922e/7520+4 TWN:9c86/7520+4 TWN:9d54/7520+4 CAS:8fc1/7520+4 CAS:91fe/7520+4 MI.U1:84b8/7520+4 MI.U1:86f4/7520+4</td><td><pre>vacuum suit</pre></td><td><pre>우주복</pre></td><td>11 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.063<br> TWN:8e15/7520+5 TWN:9015/7520+5 TWN:91a8/7520+5 TWN:922e/7520+5 TWN:9c86/7520+5 TWN:9d54/7520+5 CAS:8fc1/7520+5 CAS:91fe/7520+5 MI.U1:84b8/7520+5 MI.U1:86f4/7520+5</td><td><pre>reflect suit</pre></td><td><pre>반사복</pre></td><td>12 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.064<br> GEN:8e0d/755d+0 MI.U1:861f/755d+0</td><td><pre>peasant</pre></td><td><pre>농부</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.065<br> GEN:8e0d/755d+1 MI.U1:861f/755d+1</td><td><pre>fighter</pre></td><td><pre>전사</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.066<br> GEN:8e0d/755d+2 MI.U1:861f/755d+2</td><td><pre>cleric</pre></td><td><pre>성직자</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.067<br> GEN:8e0d/755d+3 MI.U1:861f/755d+3</td><td><pre>wizard</pre></td><td><pre>마법사</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.068<br> GEN:8e0d/755d+4 MI.U1:861f/755d+4</td><td><pre>thief</pre></td><td><pre>도적</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.069<br> OUT:93c7/757c+0 OUT:9a86/757c+0 TWN:9c3c/757c+0 MI.U1:870f/757c+0</td><td><pre>foot</pre></td><td><pre>도보</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.070<br> OUT:93c7/757c+1 OUT:9a86/757c+1 TWN:9c3c/757c+1 MI.U1:870f/757c+1</td><td><pre>horse</pre></td><td><pre>말</pre></td><td>5 / 3</td><td>1</td></tr>
<tr><td>MI.U1.vocabulary.071<br> OUT:93c7/757c+2 OUT:9a86/757c+2 TWN:9c3c/757c+2 MI.U1:870f/757c+2</td><td><pre>cart</pre></td><td><pre>수레</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.072<br> OUT:93c7/757c+3 OUT:9a86/757c+3 TWN:9c3c/757c+3 MI.U1:870f/757c+3</td><td><pre>raft</pre></td><td><pre>뗏목</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.073<br> OUT:93c7/757c+4 OUT:9a86/757c+4 TWN:9c3c/757c+4 MI.U1:870f/757c+4</td><td><pre>frigate</pre></td><td><pre>호위함</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.074<br> OUT:93c7/757c+5 OUT:9a86/757c+5 TWN:9c3c/757c+5 MI.U1:870f/757c+5</td><td><pre>aircar</pre></td><td><pre>비행차</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.075<br> OUT:93c7/757c+6 OUT:9a86/757c+6 TWN:9c3c/757c+6 MI.U1:870f/757c+6</td><td><pre>shuttle</pre></td><td><pre>왕복선</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.076<br> OUT:93c7/757c+7 OUT:9a86/757c+7 TWN:9c3c/757c+7 MI.U1:870f/757c+7</td><td><pre>phantom</pre></td><td><pre>팬텀</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.077<br> OUT:93c7/757c+8 OUT:9a86/757c+8 TWN:9c3c/757c+8 MI.U1:870f/757c+8</td><td><pre>star cruiser</pre></td><td><pre>우주 순양함</pre></td><td>12 / 16</td><td>6</td></tr>
<tr><td>MI.U1.vocabulary.078<br> OUT:93c7/757c+9 OUT:9a86/757c+9 TWN:9c3c/757c+9 MI.U1:870f/757c+9</td><td><pre>battle base</pre></td><td><pre>전투 기지</pre></td><td>11 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.079<br> OUT:93c7/757c+10 OUT:9a86/757c+10 TWN:9c3c/757c+10 MI.U1:870f/757c+10</td><td><pre>time machine</pre></td><td><pre>시간 여행선</pre></td><td>12 / 16</td><td>6</td></tr>
<tr><td>MI.U1.vocabulary.080<br> Up OUT:8aa5/75cb+0 MI.U1:82d0/75cb+0 MI.U1:82d8/75cb+0</td><td><pre>North</pre></td><td><pre>북쪽</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.081<br> Down OUT:8aa5/75cb+1 MI.U1:82d0/75cb+1 MI.U1:82d8/75cb+1</td><td><pre>South</pre></td><td><pre>남쪽</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.082<br> Right OUT:8aa5/75cb+2 MI.U1:82d0/75cb+2 MI.U1:82d8/75cb+2</td><td><pre>East</pre></td><td><pre>동쪽</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.083<br> Left OUT:8aa5/75cb+3 MI.U1:82d0/75cb+3 MI.U1:82d8/75cb+3</td><td><pre>West</pre></td><td><pre>서쪽</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.084<br> Space OUT:8aa5/75cb+4 MI.U1:82d0/75cb+4 MI.U1:82d8/75cb+4</td><td><pre>Pass</pre></td><td><pre>대기</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.085<br> Ctrl-A OUT:8aa5/75cb+5 MI.U1:82d0/75cb+5 MI.U1:82d8/75cb+5</td><td><pre>Accelerator</pre></td><td><pre>가속</pre></td><td>11 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.086<br> A OUT:8aa5/75cb+6 MI.U1:82d0/75cb+6 MI.U1:82d8/75cb+6</td><td><pre>Attack </pre></td><td><pre>공격 </pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.087<br> B OUT:8aa5/75cb+7 MI.U1:82d0/75cb+7 MI.U1:82d8/75cb+7</td><td><pre>Board </pre></td><td><pre>탑승 </pre></td><td>6 / 7</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.088<br> C OUT:8aa5/75cb+8 MI.U1:82d0/75cb+8 MI.U1:82d8/75cb+8</td><td><pre>Cast </pre></td><td><pre>주문 </pre></td><td>5 / 7</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.089<br> D OUT:8aa5/75cb+9 MI.U1:82d0/75cb+9 MI.U1:82d8/75cb+9</td><td><pre>Drop</pre></td><td><pre>버리기</pre></td><td>4 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.090<br> E OUT:8aa5/75cb+10 MI.U1:82d0/75cb+10 MI.U1:82d8/75cb+10</td><td><pre>Enter</pre></td><td><pre>진입</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.091<br> F OUT:8aa5/75cb+11 MI.U1:82d0/75cb+11 MI.U1:82d8/75cb+11</td><td><pre>Fire </pre></td><td><pre>발사 </pre></td><td>5 / 7</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.092<br> G OUT:8aa5/75cb+12 MI.U1:82d0/75cb+12 MI.U1:82d8/75cb+12</td><td><pre>Get</pre></td><td><pre>줍기</pre></td><td>3 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.093<br> H OUT:8aa5/75cb+13 MI.U1:82d0/75cb+13 MI.U1:82d8/75cb+13</td><td><pre>HyperJump</pre></td><td><pre>초공간 도약</pre></td><td>9 / 16</td><td>6</td></tr>
<tr><td>MI.U1.vocabulary.094<br> I OUT:8aa5/75cb+14 MI.U1:82d0/75cb+14 MI.U1:82d8/75cb+14</td><td><pre>Inform and search</pre></td><td><pre>주변 조사</pre></td><td>17 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.095<br> K OUT:8aa5/75cb+15 MI.U1:82d0/75cb+15 MI.U1:82d8/75cb+15</td><td><pre>K-limb</pre></td><td><pre>오르내리기</pre></td><td>6 / 15</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.096<br> N OUT:8aa5/75cb+16 MI.U1:82d0/75cb+16 MI.U1:82d8/75cb+16</td><td><pre>Noise</pre></td><td><pre>소리</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.097<br> O OUT:8aa5/75cb+17 MI.U1:82d0/75cb+17 MI.U1:82d8/75cb+17</td><td><pre>Open</pre></td><td><pre>열기</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.098<br> Q OUT:8aa5/75cb+18 MI.U1:82d0/75cb+18 MI.U1:82d8/75cb+18</td><td><pre>Quit- saving game...</pre></td><td><pre>종료 - 저장 중... </pre></td><td>20 / 23</td><td>13</td></tr>
<tr><td>MI.U1.vocabulary.099<br> R OUT:8aa5/75cb+19 MI.U1:82d0/75cb+19 MI.U1:82d8/75cb+19</td><td><pre>Ready Weapon,Armour,Spell: </pre></td><td><pre>장비 선택 W무기,A갑옷,S주문: </pre></td><td>27 / 39</td><td>19</td></tr>
<tr><td>MI.U1.vocabulary.100<br> S OUT:8aa5/75cb+20 MI.U1:82d0/75cb+20 MI.U1:82d8/75cb+20</td><td><pre>Steal</pre></td><td><pre>훔치기</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.101<br> T OUT:8aa5/75cb+21 MI.U1:82d0/75cb+21 MI.U1:82d8/75cb+21</td><td><pre>Transact</pre></td><td><pre>거래</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.102<br> U OUT:8aa5/75cb+22 MI.U1:82d0/75cb+22 MI.U1:82d8/75cb+22</td><td><pre>Unlock</pre></td><td><pre>잠금 해제</pre></td><td>6 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.103<br> V OUT:8aa5/75cb+23 MI.U1:82d0/75cb+23 MI.U1:82d8/75cb+23</td><td><pre>View</pre></td><td><pre>시점</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.104<br> X OUT:8aa5/75cb+24 MI.U1:82d0/75cb+24 MI.U1:82d8/75cb+24</td><td><pre>X-it</pre></td><td><pre>내리기</pre></td><td>4 / 9</td><td>3</td></tr>
<tr><td>MI.U1.vocabulary.105<br> Z OUT:8aa5/75cb+25 MI.U1:82d0/75cb+25 MI.U1:82d8/75cb+25</td><td><pre>Ztats</pre></td><td><pre>상태</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.vocabulary.106<br> MI.U1:8727/7687+0</td><td><pre>Red Gem</pre></td><td><pre>붉은 보석</pre></td><td>7 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.107<br> MI.U1:8727/7687+1</td><td><pre>Green Gem</pre></td><td><pre>초록 보석</pre></td><td>9 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.108<br> MI.U1:8727/7687+2</td><td><pre>Blue Gem</pre></td><td><pre>푸른 보석</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>MI.U1.vocabulary.109<br> MI.U1:8727/7687+3</td><td><pre>White Gem</pre></td><td><pre>흰 보석</pre></td><td>9 / 10</td><td>4</td></tr>
<tr><td>MI.U1.disk.000<br> MI.U1:7de3/7df9+0</td><td><pre>Ultima</pre></td><td><pre>울티마</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>MI.U1.disk.001<br> MI.U1:7de3/7df9+1</td><td><pre>Player</pre></td><td><pre>플레이어</pre></td><td>6 / 12</td><td>4</td></tr>
<tr><td>MI.U1.ready.000<br> OUT:8ad5/84c4+0 MI.U1:8481/84c4+0</td><td><pre>nothing</pre></td><td><pre>없음</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>MI.U1.ready.001<br> MI.U1:8481/84c4+1</td><td><pre>spell:</pre></td><td><pre>주문:</pre></td><td>6 / 7</td><td>3</td></tr>
<tr><td>MI.U1.ready.002<br> MI.U1:8481/84c4+2</td><td><pre>weapon:</pre></td><td><pre>무기:</pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>MI.U1.ready.003<br> MI.U1:8481/84c4+3</td><td><pre>armour:</pre></td><td><pre>갑옷:</pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>MI.U1.enemy.000<br> MI.U1:86e0/86c7+0</td><td><pre>Enemy vessels</pre></td><td><pre>적 함선</pre></td><td>13 / 10</td><td>4</td></tr>
<tr><td>MI.U1.inline.7dd3<br>fresh</td><td><pre> Put in the </pre></td><td><pre> </pre></td><td>13 / 7</td><td>1</td></tr>
<tr><td>MI.U1.inline.7de8<br></td><td><pre> Disk</pre></td><td><pre> 디스크를 넣으시오</pre></td><td>6 / 26</td><td>10</td></tr>
<tr><td>MI.U1.inline.82af<br></td><td><pre>Huh?</pre></td><td><pre>뭐라고?</pre></td><td>5 / 10</td><td>4</td></tr>
<tr><td>MI.U1.inline.8337<br>line, line, line</td><td><pre>Hits <br>Food <br>Exp. <br>Coin </pre></td><td><pre>생명력<br>식량<br>경험치<br>소지금</pre></td><td>24 / 51</td><td>3</td></tr>
<tr><td>MI.U1.inline.83eb<br>fresh</td><td><pre> Hmmmm... no effect?</pre></td><td><pre> 흠... 효과가 없나?</pre></td><td>21 / 31</td><td>13</td></tr>
<tr><td>MI.U1.inline.851e<br>glyph:0e, glyph:18 x=14 y=0</td><td><pre>◆ Ready ◆</pre></td><td><pre>◆ 장비 선택 ◆</pre></td><td>10 / 35</td><td>9</td></tr>
<tr><td>MI.U1.inline.8552<br>key:item x=13 y=None</td><td><pre>a) </pre></td><td><pre>a) </pre></td><td>4 / 12</td><td>3</td></tr>
<tr><td>MI.U1.inline.85bc<br>glyph:0e, glyph:18, line, line x=12 y=0</td><td><pre>◆ Inventory ◆<br><br>Player: </pre></td><td><pre>◆ 소지품 ◆<br><br>이름: </pre></td><td>24 / 51</td><td>7</td></tr>
<tr><td>MI.U1.inline.85da<br>line</td><td><pre><br>A level </pre></td><td><pre><br>레벨 </pre></td><td>10 / 13</td><td>3</td></tr>
<tr><td>MI.U1.inline.8603<br></td><td><pre>fe</pre></td><td><pre>여성 </pre></td><td>3 / 7</td><td>3</td></tr>
<tr><td>MI.U1.inline.8609<br>sex:male</td><td><pre>male </pre></td><td><pre>남성 </pre></td><td>6 / 10</td><td>3</td></tr>
<tr><td>MI.U1.inline.865d<br></td><td><pre>Copper pence....</pre></td><td><pre>동화..............</pre></td><td>17 / 20</td><td>16</td></tr>
<tr><td>MI.U1.inline.8682<br></td><td><pre>Silver pieces...</pre></td><td><pre>은화..............</pre></td><td>17 / 20</td><td>16</td></tr>
<tr><td>MI.U1.inline.86a1<br></td><td><pre>Gold Crowns....</pre></td><td><pre>금화.............</pre></td><td>16 / 19</td><td>15</td></tr>
<tr><td>MI.U1.inline.8792<br> x=13 y=18</td><td><pre>more</pre></td><td><pre>다음</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>MI.U1.inline.87fa<br>fresh</td><td><pre> Press Space to continue: </pre></td><td><pre> 계속하려면 스페이스 키: </pre></td><td>27 / 41</td><td>15</td></tr>
<tr><td>MI.U1.inline.8852<br></td><td><pre> off</pre></td><td><pre> 끔</pre></td><td>5 / 4</td><td>2</td></tr>
<tr><td>MI.U1.inline.8868<br></td><td><pre> on</pre></td><td><pre> 켬</pre></td><td>4 / 4</td><td>2</td></tr>
<tr><td>MI.U1.inline.8876<br></td><td><pre>, thou art dead.</pre></td><td><pre>, 그대는 죽었다.</pre></td><td>17 / 22</td><td>10</td></tr>
</table>

## GEN

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>GEN.sex.000<br> GEN:8d93/9043+0</td><td><pre>male</pre></td><td><pre>남성</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>GEN.sex.001<br> GEN:8d93/9043+1</td><td><pre>female</pre></td><td><pre>여성</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>GEN.inline.896c<br>glyph:1b, glyph:1b, glyph:1b, glyph:1b, glyph:1b, glyph:1b, line, line, space:14, line, space:14, line, space:13, line, line, line, space:7, line, space:7, line, line, space:13 x=12 y=6</td><td><pre>◆◆◆ Ultima I ◆◆◆<br><br>              from darkest<br>              dungeons, to<br>             deepest space!<br><br><br>       a) Generate new character<br>       b) Continue previous game<br><br>             Thy choice: </pre></td><td><pre>◆◆◆ 울티마 I ◆◆◆<br><br>              가장 어두운<br>              지하 미궁에서<br>             깊은 우주까지!<br><br><br>       a) 새 인물 만들기<br>       b) 이전 게임 계속하기<br><br>             선택하시오: </pre></td><td>139 / 315</td><td>21</td></tr>
<tr><td>GEN.inline.8a33<br> x=2 y=21</td><td><pre>Please put in the Player disk.</pre></td><td><pre>플레이어 디스크를 넣으시오.</pre></td><td>31 / 39</td><td>15</td></tr>
<tr><td>GEN.inline.8acd<br>glyph:0e, glyph:18, indent x=8 y=0</td><td><pre>◆ Character Generation ◆<br> </pre></td><td><pre>◆ 인물 만들기 ◆<br> </pre></td><td>26 / 46</td><td>10</td></tr>
<tr><td>GEN.inline.8b34<br>indent, indent, indent, indent, indent x=1 y=15</td><td><pre> Move cursor with up and down arrows<br>  (or return and slash keys), increase<br>  and decrease attributes with left<br>  and right arrows.  Press space bar<br>  when finished, or escape key to<br>  return to main menu.</pre></td><td><pre> 위아래 화살표로 커서를 옮기시오.<br>  리턴과 / 키로도 이동할 수 있소.<br>  왼쪽 화살표로 능력치를 낮추고<br>  오른쪽 화살표로 높이시오.<br>  다 마치면 스페이스 키를 누르시오.<br>  처음 메뉴로 돌아가려면 ESC를 누르시오.</pre></td><td>201 / 313</td><td>25</td></tr>
<tr><td>GEN.inline.8c8b<br>line, space:11, line, space:11, line, space:11 x=11 y=18</td><td><pre>a) Human<br>           b) Elf<br>           c) Dwarf<br>           d) Bobbit</pre></td><td><pre>a) 인간<br>           b) 엘프<br>           c) 드워프<br>           d) 보빗</pre></td><td>41 / 87</td><td>17</td></tr>
<tr><td>GEN.inline.8cbb<br> x=2 y=16</td><td><pre>Select thy race: </pre></td><td><pre>종족을 고르시오: </pre></td><td>18 / 24</td><td>10</td></tr>
<tr><td>GEN.inline.8ce5<br> x=13 y=12</td><td><pre>Race  </pre></td><td><pre>종족  </pre></td><td>7 / 8</td><td>4</td></tr>
<tr><td>GEN.inline.8d43<br>line, space:11 x=11 y=18</td><td><pre>a) Male<br>           b) Female</pre></td><td><pre>a) 남성<br>           b) 여성</pre></td><td>20 / 34</td><td>16</td></tr>
<tr><td>GEN.inline.8d5e<br> x=2 y=16</td><td><pre>Select thy sex: </pre></td><td><pre>성별을 고르시오: </pre></td><td>17 / 24</td><td>10</td></tr>
<tr><td>GEN.inline.8d87<br> x=14 y=13</td><td><pre>Sex  </pre></td><td><pre>성별  </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>GEN.inline.8d9f<br>line, space:11, line, space:11, line, space:11 x=11 y=18</td><td><pre>a) Fighter<br>           b) Cleric<br>           c) Wizard<br>           d) Thief</pre></td><td><pre>a) 전사<br>           b) 성직자<br>           c) 마법사<br>           d) 도적</pre></td><td>46 / 90</td><td>17</td></tr>
<tr><td>GEN.inline.8dd4<br> x=2 y=16</td><td><pre>Select thy class: </pre></td><td><pre>직업을 고르시오: </pre></td><td>19 / 24</td><td>10</td></tr>
<tr><td>GEN.inline.8dff<br> x=12 y=14</td><td><pre>Class  </pre></td><td><pre>직업  </pre></td><td>8 / 8</td><td>4</td></tr>
<tr><td>GEN.inline.8e67<br> x=2 y=16</td><td><pre>Enter thy name: </pre></td><td><pre>이름을 입력하시오: </pre></td><td>17 / 27</td><td>11</td></tr>
<tr><td>GEN.inline.8eee<br>indent x=2 y=20</td><td><pre><br>  Save this character? (Y-N) </pre></td><td><pre><br>  이 인물을 저장할까요? (Y-N) </pre></td><td>30 / 46</td><td>21</td></tr>
<tr><td>GEN.inline.8f39<br> x=2 y=20</td><td><pre>The disk is write protected.</pre></td><td><pre>쓰기 금지된 디스크입니다.</pre></td><td>29 / 36</td><td>14</td></tr>
<tr><td>GEN.inline.8f5f<br>indent x=2 y=20</td><td><pre>No player disk found.<br>  Format a new player disk? (Y-N) </pre></td><td><pre>플레이어 디스크가 없습니다.<br>  새 플레이어 디스크를 초기화할까요? (Y-N) </pre></td><td>56 / 104</td><td>28</td></tr>
<tr><td>GEN.inline.8fc6<br> x=5 y=3</td><td><pre>Points left to distribute: </pre></td><td><pre>남은 능력치 점수: </pre></td><td>28 / 25</td><td>11</td></tr>
<tr><td>GEN.inline.90ef<br>indent x=2 y=20</td><td><pre>Enter the Slot &amp; Drive numbers<br>  for the new player disk.</pre></td><td><pre>새 플레이어 디스크의 슬롯과<br>  드라이브 번호를 입력하시오.</pre></td><td>57 / 87</td><td>17</td></tr>
<tr><td>GEN.inline.912f<br> x=9 y=9</td><td><pre>Slot: ( )</pre></td><td><pre>슬롯:   ( )</pre></td><td>10 / 13</td><td>9</td></tr>
<tr><td>GEN.inline.9140<br> x=8 y=11</td><td><pre>Drive: ( )</pre></td><td><pre>드라이브:  ( )</pre></td><td>11 / 18</td><td>10</td></tr>
<tr><td>GEN.inline.9211<br> x=2 y=20</td><td><pre>No Disk II connected.</pre></td><td><pre>Disk II가 연결되지 않았습니다.</pre></td><td>22 / 40</td><td>20</td></tr>
<tr><td>GEN.inline.9255<br> x=2 y=20</td><td><pre>Erase </pre></td><td><pre>지울까요? 대상: </pre></td><td>7 / 22</td><td>10</td></tr>
<tr><td>GEN.inline.9266<br></td><td><pre>Non-ProDOS disk</pre></td><td><pre>ProDOS 형식이 아닌 디스크</pre></td><td>16 / 33</td><td>17</td></tr>
<tr><td>GEN.inline.92a0<br></td><td><pre>? (Y-N) </pre></td><td><pre>  (Y-N) </pre></td><td>9 / 8</td><td>8</td></tr>
<tr><td>GEN.inline.92de<br> x=2 y=20</td><td><pre>Unable to format disk.</pre></td><td><pre>디스크를 초기화할 수 없습니다.</pre></td><td>23 / 43</td><td>17</td></tr>
<tr><td>GEN.inline.92ff<br> x=2 y=20</td><td><pre>Disk is write protected.</pre></td><td><pre>쓰기 금지된 디스크입니다.</pre></td><td>25 / 36</td><td>14</td></tr>
<tr><td>GEN.inline.931e<br> x=2 y=20</td><td><pre>Disk drive speed error.</pre></td><td><pre>드라이브 회전 속도 오류입니다.</pre></td><td>24 / 43</td><td>17</td></tr>
<tr><td>GEN.inline.935a<br> x=2 y=20</td><td><pre>Format failed.  MLI error #</pre></td><td><pre>초기화 실패. MLI 오류 #</pre></td><td>28 / 30</td><td>16</td></tr>
<tr><td>GEN.inline.939a<br> x=2 y=21</td><td><pre>Press Space to continue: </pre></td><td><pre>계속하려면 스페이스 키: </pre></td><td>26 / 34</td><td>14</td></tr>
</table>

## OUT

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>OUT.signs.000<br> OUT:9a38/9ade+0</td><td><pre>You are at sea</pre></td><td><pre>바다 위에 있다</pre></td><td>14 / 20</td><td>8</td></tr>
<tr><td>OUT.signs.001<br>indent OUT:9a38/9ade+1</td><td><pre>You are in the lands<br> of </pre></td><td><pre>현재 위치<br> 영토: </pre></td><td>24 / 29</td><td>5</td></tr>
<tr><td>OUT.signs.002<br> OUT:9a38/9ade+2</td><td><pre>You are in the woods</pre></td><td><pre>숲속에 있다</pre></td><td>20 / 16</td><td>6</td></tr>
<tr><td>OUT.signs.003<br> OUT:93ce/9b18+0</td><td><pre>You can&#x27;t walk on water!</pre></td><td><pre>물 위는 걸을 수 없다!</pre></td><td>24 / 29</td><td>13</td></tr>
<tr><td>OUT.signs.004<br> OUT:93ce/9b18+1</td><td><pre>Mountains are impassable!</pre></td><td><pre>산을 넘을 수 없다!</pre></td><td>25 / 25</td><td>11</td></tr>
<tr><td>OUT.signs.005<br> OUT:93ce/9b18+2</td><td><pre>Aircars can&#x27;t pass woods!</pre></td><td><pre>비행차로 숲을 통과할 수 없다!</pre></td><td>25 / 41</td><td>17</td></tr>
<tr><td>OUT.signs.006<br> OUT:93ce/9b18+3</td><td><pre>s like water!</pre></td><td><pre>에는 물이 제격이다!</pre></td><td>13 / 27</td><td>11</td></tr>
<tr><td>OUT.signs.007<br>indent, indent, indent, space:7, indent, indent, space:4 OUT:9143/9b6f+0</td><td><pre><br> <br> <br>        The sign reads:<br> <br>     &quot;GO EAST TO GO EAST!&quot;</pre></td><td><pre><br> <br> <br>        표지판에 적혀 있다.<br> <br>     &quot;동쪽으로 가려면 동쪽으로!&quot;</pre></td><td>45 / 123</td><td>21</td></tr>
<tr><td>OUT.signs.008<br>indent, indent, indent, space:5, indent, indent, space:9 OUT:9143/9b6f+1</td><td><pre><br> <br> <br>      The grave is marked:<br> <br>          &quot;VAE VICTIS&quot;</pre></td><td><pre><br> <br> <br>      비석에 새겨져 있다.<br> <br>          &quot;패자에게 화 있으라&quot;</pre></td><td>41 / 113</td><td>22</td></tr>
<tr><td>OUT.signs.009<br>indent, indent, indent, space:7, indent, indent, space:6 OUT:9143/9b6f+2</td><td><pre><br> <br> <br>        The sign reads:<br> <br>       &quot;OMNIA MUTANTUR!&quot;</pre></td><td><pre><br> <br> <br>        표지판에 적혀 있다.<br> <br>       &quot;모든 것은 변한다!&quot;</pre></td><td>41 / 111</td><td>19</td></tr>
<tr><td>OUT.signs.010<br>indent, indent, space:7, indent, indent, space:7, indent, indent, space:2, indent, space:2 OUT:9143/9b6f+3</td><td><pre><br> <br>        The sign reads:<br> <br>        &quot;ULTIMA THULE!&quot;<br> <br>   The sky grows dark, and a<br>   strong magic engulfs you!</pre></td><td><pre><br> <br>        표지판에 적혀 있다.<br> <br>        &quot;세상의 끝!&quot;<br> <br>   하늘이 어두워지고<br>   강력한 마법이 온몸을 감싼다!</pre></td><td>95 / 200</td><td>19</td></tr>
<tr><td>OUT.signs.011<br>indent, indent, indent, space:8, indent, indent, space:2 OUT:9143/9b6f+4</td><td><pre><br> <br> <br>         A sign reads:<br> <br>   &quot;FORTES FORTUNA ADIUVAT!&quot;</pre></td><td><pre><br> <br> <br>         표지판에 적혀 있다.<br> <br>   &quot;행운은 용감한 자의 편이다!&quot;</pre></td><td>47 / 124</td><td>20</td></tr>
<tr><td>OUT.signs.012<br>space:8, indent, space:5, indent, indent, space:3, indent, space:8, indent, space:6, indent, space:3, indent, indent, space:3, indent, space:2 OUT:9143/9b6f+5</td><td><pre>        On a pedestal,<br>      these words appear:<br> <br>    &quot;MY NAME IS OZYMANDIAS,<br>         KING OF KINGS:<br>       LOOK ON MY WORKS,<br>    YE MIGHTY, AND DESPAIR!&quot;<br> <br>    Nothing beside remains.<br>   You feel a strange force!</pre></td><td><pre>        받침대 위에<br>      이런 글이 새겨져 있다.<br> <br>    &quot;내 이름은 오지만디아스,<br>         왕 중의 왕이다.<br>       권세 있는 자들아,<br>    내 업적을 보고 절망하라!&quot;<br> <br>    그 곁에는 아무것도 없다.<br>   기묘한 힘이 느껴진다!</pre></td><td>184 / 369</td><td>19</td></tr>
<tr><td>OUT.signs.013<br>indent, indent, indent, indent, space:3, indent, space:7 OUT:9143/9b6f+6</td><td><pre><br> <br> <br> <br>    You feel a strong magic<br>        surrounding you!</pre></td><td><pre><br> <br> <br> <br>    강력한 마법이 온몸을<br>        감싸는 게 느껴진다!</pre></td><td>48 / 114</td><td>19</td></tr>
<tr><td>OUT.signs.014<br>indent, indent, indent, space:4, indent, indent OUT:9143/9b6f+7</td><td><pre><br> <br> <br>     You hear someone say,<br> <br>  &quot;TURRIS-SCIENTIA-MAGNOPERE&quot;</pre></td><td><pre><br> <br> <br>     누군가 말하는 소리가 들린다.<br> <br>  &quot;투리스 스키엔티아 마그노페레&quot;</pre></td><td>56 / 133</td><td>21</td></tr>
<tr><td>OUT.incantation.000<br>indent OUT:8f99/901a+0</td><td><pre><br> &quot;DELCIO-ERE-UI!&quot; </pre></td><td><pre><br> &quot;델키오 에레 우이!&quot; </pre></td><td>18 / 35</td><td>14</td></tr>
<tr><td>OUT.incantation.001<br>indent OUT:8f99/901a+1</td><td><pre><br> &quot;INTERFICIO-NUNC!&quot; </pre></td><td><pre><br> &quot;인테르피키오 눈크!&quot; </pre></td><td>20 / 37</td><td>14</td></tr>
<tr><td>OUT.inline.8a1d<br>indent</td><td><pre><br> Attempting resurrection!</pre></td><td><pre><br> 부활을 시도한다!</pre></td><td>26 / 31</td><td>10</td></tr>
<tr><td>OUT.inline.8a90<br></td><td><pre>: </pre></td><td><pre>: </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>OUT.inline.8b36<br></td><td><pre>with </pre></td><td><pre>무기: </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>OUT.inline.8b5b<br>indent</td><td><pre><br> Miss!</pre></td><td><pre><br> 빗나갔다!</pre></td><td>7 / 21</td><td>6</td></tr>
<tr><td>OUT.inline.8b8e<br>indent</td><td><pre><br> Missed</pre></td><td><pre><br> 공격 실패</pre></td><td>8 / 21</td><td>6</td></tr>
<tr><td>OUT.inline.8bc4<br>indent</td><td><pre><br> Hit</pre></td><td><pre><br> 명중</pre></td><td>5 / 14</td><td>3</td></tr>
<tr><td>OUT.inline.8bde<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>OUT.inline.8bee<br>indent</td><td><pre><br> Killed</pre></td><td><pre><br> 처치</pre></td><td>8 / 14</td><td>3</td></tr>
<tr><td>OUT.inline.8c31<br></td><td><pre>copper! </pre></td><td><pre>동화! </pre></td><td>9 / 8</td><td>4</td></tr>
<tr><td>OUT.inline.8c45<br></td><td><pre>silver! </pre></td><td><pre>은화! </pre></td><td>9 / 8</td><td>4</td></tr>
<tr><td>OUT.inline.8c55<br></td><td><pre>gold!</pre></td><td><pre>금화!</pre></td><td>6 / 7</td><td>3</td></tr>
<tr><td>OUT.inline.8c84<br></td><td><pre> the </pre></td><td><pre> 대상: </pre></td><td>6 / 9</td><td>5</td></tr>
<tr><td>OUT.inline.8c95<br></td><td><pre>! </pre></td><td><pre>! </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>OUT.inline.8cf8<br></td><td><pre>X-it thy craft first!</pre></td><td><pre>먼저 탈것에서 내리시오(X)!</pre></td><td>22 / 36</td><td>16</td></tr>
<tr><td>OUT.inline.8d22<br></td><td><pre>nothing to Board!</pre></td><td><pre>탈것이 없다!</pre></td><td>18 / 17</td><td>7</td></tr>
<tr><td>OUT.inline.8d57<br></td><td><pre>Mount </pre></td><td><pre>올라탄다: </pre></td><td>7 / 14</td><td>6</td></tr>
<tr><td>OUT.inline.8d99<br>line, line, line, line, space:3, line, space:3, line, line, space:13, line, space:13, line, line</td><td><pre><br><br><br><br>   Entering the craft, thou dost<br>   remark upon four holes marked:<br><br>             o  o  o  o<br>             R  G  B  W<br><br></pre></td><td><pre><br><br><br><br>   안에 들어서니 구멍 네 개가 보인다.<br>   구멍마다 이런 표시가 있다.<br><br>             o  o  o  o<br>             R  G  B  W<br><br></pre></td><td>98 / 203</td><td>23</td></tr>
<tr><td>OUT.inline.8e0c<br>space:2, line, space:2</td><td><pre>  Thou canst not determine how to<br>  operate the craft at this time.</pre></td><td><pre>  지금은 이 장치를 어떻게 작동하는지<br>  알 수 없다.</pre></td><td>68 / 88</td><td>21</td></tr>
<tr><td>OUT.inline.8e93<br>space:5, line, space:4</td><td><pre>     Thou hast not all the gems<br>    needed to operate thy craft!</pre></td><td><pre>     이 장치를 작동하는 데 필요한<br>    보석을 다 모으지 못했다!</pre></td><td>60 / 98</td><td>21</td></tr>
<tr><td>OUT.inline.8f2f<br>indent</td><td><pre><br> You&#x27;ve used up that spell!</pre></td><td><pre><br> 그 주문은 다 썼다!</pre></td><td>28 / 33</td><td>12</td></tr>
<tr><td>OUT.inline.8f5c<br>indent</td><td><pre><br> Failed, dungeon spell only!</pre></td><td><pre><br> 실패! 지하 미궁 전용 주문이다!</pre></td><td>29 / 50</td><td>19</td></tr>
<tr><td>OUT.inline.8fb8<br></td><td><pre>Failed!</pre></td><td><pre>실패!</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>OUT.inline.8fc9<br></td><td><pre>Miss!</pre></td><td><pre>빗나갔다!</pre></td><td>6 / 13</td><td>5</td></tr>
<tr><td>OUT.inline.9040<br>indent</td><td><pre><br> &quot;POTENTIS-LAUDIS!&quot;</pre></td><td><pre><br> &quot;포텐티스 라우디스!&quot;</pre></td><td>20 / 36</td><td>13</td></tr>
<tr><td>OUT.inline.906d<br></td><td><pre> Shazam!</pre></td><td><pre> 샤잠!</pre></td><td>9 / 8</td><td>4</td></tr>
<tr><td>OUT.inline.9097<br>indent</td><td><pre><br> Monster removed!</pre></td><td><pre><br> 괴물이 사라졌다!</pre></td><td>18 / 31</td><td>10</td></tr>
<tr><td>OUT.inline.90dd<br></td><td><pre>ing...</pre></td><td><pre> 중...</pre></td><td>7 / 7</td><td>5</td></tr>
<tr><td>OUT.inline.9162<br>fresh</td><td><pre> A Quest is completed!</pre></td><td><pre> 임무를 완수했다!</pre></td><td>23 / 30</td><td>10</td></tr>
<tr><td>OUT.inline.91a9<br>indent</td><td><pre><br> You find a</pre></td><td><pre><br> 발견:</pre></td><td>12 / 15</td><td>4</td></tr>
<tr><td>OUT.call.91c4<br></td><td><pre>n</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>OUT.inline.9211<br>fresh</td><td><pre> Thou dost gain </pre></td><td><pre> 능력치 상승: +</pre></td><td>17 / 26</td><td>10</td></tr>
<tr><td>OUT.inline.9251<br></td><td><pre>cannons</pre></td><td><pre>대포</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>OUT.inline.9263<br></td><td><pre>what</pre></td><td><pre>무엇을?</pre></td><td>5 / 10</td><td>4</td></tr>
<tr><td>OUT.inline.926e<br></td><td><pre>lasers</pre></td><td><pre>레이저</pre></td><td>7 / 9</td><td>3</td></tr>
<tr><td>OUT.inline.927e<br>indent</td><td><pre><br> Miss!</pre></td><td><pre><br> 빗나갔다!</pre></td><td>7 / 21</td><td>6</td></tr>
<tr><td>OUT.inline.92ae<br>indent</td><td><pre><br> Missed</pre></td><td><pre><br> 공격 실패</pre></td><td>8 / 21</td><td>6</td></tr>
<tr><td>OUT.inline.92e5<br></td><td><pre>saved.</pre></td><td><pre>저장 완료.</pre></td><td>7 / 14</td><td>6</td></tr>
<tr><td>OUT.inline.92fd<br></td><td><pre> what</pre></td><td><pre> 무엇을?</pre></td><td>6 / 11</td><td>5</td></tr>
<tr><td>OUT.inline.9313<br></td><td><pre>Thou canst not leave it here!</pre></td><td><pre>여기 두고 갈 수 없다!</pre></td><td>30 / 29</td><td>13</td></tr>
<tr><td>OUT.inline.937b<br></td><td><pre>Can&#x27;t travel on land!</pre></td><td><pre>육지로 갈 수 없다!</pre></td><td>22 / 25</td><td>11</td></tr>
<tr><td>OUT.inline.93d9<br></td><td><pre>Blocked by a</pre></td><td><pre>앞을 가로막는 적:</pre></td><td>13 / 24</td><td>10</td></tr>
<tr><td>OUT.call.93fd<br></td><td><pre>n</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>OUT.inline.9848<br></td><td><pre> attacks! </pre></td><td><pre> 공격! </pre></td><td>11 / 9</td><td>5</td></tr>
<tr><td>OUT.inline.988a<br></td><td><pre>Missed!</pre></td><td><pre>빗나갔다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>OUT.inline.98a1<br></td><td><pre>Hit! </pre></td><td><pre>명중! </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>OUT.inline.98c6<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>OUT.inline.9a50<br></td><td><pre>the city of </pre></td><td><pre>도시 </pre></td><td>13 / 7</td><td>3</td></tr>
</table>

## TWN

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>TWN.shops.000<br> TWN:9187/a50f+0</td><td><pre>Super Duper&#x27;s Transport, Inc.</pre></td><td><pre>슈퍼두퍼 운송 회사</pre></td><td>29 / 26</td><td>10</td></tr>
<tr><td>TWN.shops.001<br> TWN:9187/a50f+1</td><td><pre> Horse and Carriage Transport</pre></td><td><pre> 말과 마차 운송사</pre></td><td>29 / 24</td><td>10</td></tr>
<tr><td>TWN.shops.002<br>indent, space:12 TWN:9187/a50f+2</td><td><pre> The Reliable Transportation<br>             Shoppe</pre></td><td><pre> 믿음직한 운송<br>             상점</pre></td><td>37 / 44</td><td>15</td></tr>
<tr><td>TWN.shops.003<br>space:6 TWN:9187/a50f+3</td><td><pre>      Quality Transport</pre></td><td><pre>      일류 운송</pre></td><td>19 / 22</td><td>11</td></tr>
<tr><td>TWN.shops.004<br>space:4 TWN:9187/a50f+4</td><td><pre>    Comfort Ride Tranports</pre></td><td><pre>    편안한 여행 운송사</pre></td><td>24 / 35</td><td>14</td></tr>
<tr><td>TWN.shops.005<br> TWN:9187/a50f+5</td><td><pre>O.K. New &amp; Used Transportation</pre></td><td><pre>오케이 신품 중고 탈것</pre></td><td>30 / 30</td><td>12</td></tr>
<tr><td>TWN.shops.006<br>space:10 TWN:9187/a50f+6</td><td><pre>          Sly Sam&#x27;s</pre></td><td><pre>          꾀돌이 샘의 가게</pre></td><td>11 / 33</td><td>19</td></tr>
<tr><td>TWN.shops.007<br> TWN:9187/a50f+7</td><td><pre>  Transportation Specialists</pre></td><td><pre>  탈것 전문점</pre></td><td>28 / 18</td><td>8</td></tr>
<tr><td>TWN.shops.008<br>space:9 TWN:9187/a5de+0</td><td><pre>         Pub de Varg</pre></td><td><pre>         바르그 술집</pre></td><td>13 / 25</td><td>15</td></tr>
<tr><td>TWN.shops.009<br>space:7 TWN:9187/a5de+1</td><td><pre>       Ye Old Local Pub</pre></td><td><pre>       오래된 동네 술집</pre></td><td>18 / 32</td><td>16</td></tr>
<tr><td>TWN.shops.010<br>space:8 TWN:9187/a5de+2</td><td><pre>        Dr. Cat&#x27;s Lair</pre></td><td><pre>        캣 박사의 소굴</pre></td><td>16 / 29</td><td>16</td></tr>
<tr><td>TWN.shops.011<br>space:6 TWN:9187/a5de+3</td><td><pre>      Dav&#x27;s House-O-Suds</pre></td><td><pre>      데이브의 거품 맥주집</pre></td><td>20 / 38</td><td>17</td></tr>
<tr><td>TWN.shops.012<br>space:3 TWN:9187/a5de+4</td><td><pre>   The Slaughtered Lamb Inn</pre></td><td><pre>   도살된 어린양 여관</pre></td><td>26 / 35</td><td>13</td></tr>
<tr><td>TWN.shops.013<br>space:5 TWN:9187/a5de+5</td><td><pre>     The Blue Boar Tavern</pre></td><td><pre>     푸른 멧돼지 주점</pre></td><td>22 / 32</td><td>14</td></tr>
<tr><td>TWN.shops.014<br>space:9 TWN:9187/a5de+6</td><td><pre>         The Open Keg</pre></td><td><pre>         열린 술통</pre></td><td>14 / 22</td><td>14</td></tr>
<tr><td>TWN.shops.015<br>space:7 TWN:9187/a5de+7</td><td><pre>       The Running Tap</pre></td><td><pre>       흐르는 술꼭지</pre></td><td>17 / 28</td><td>14</td></tr>
<tr><td>TWN.shops.016<br> TWN:9187/a670+0</td><td><pre> Chad the Mad&#x27;s Magic Shoppe</pre></td><td><pre> 미치광이 채드의 마법 상점</pre></td><td>28 / 37</td><td>15</td></tr>
<tr><td>TWN.shops.017<br>space:7 TWN:9187/a670+1</td><td><pre>       Mystic Melinda&#x27;s</pre></td><td><pre>       신비의 멜린다</pre></td><td>18 / 28</td><td>14</td></tr>
<tr><td>TWN.shops.018<br>space:8 TWN:9187/a670+2</td><td><pre>        Words of Power</pre></td><td><pre>        힘의 언어</pre></td><td>16 / 22</td><td>13</td></tr>
<tr><td>TWN.shops.019<br> TWN:9187/a670+3</td><td><pre>Psychic Sam&#x27;s Magical Emporium</pre></td><td><pre>영매 샘의 마법 백화점</pre></td><td>30 / 30</td><td>12</td></tr>
<tr><td>TWN.shops.020<br>space:3 TWN:9187/a670+4</td><td><pre>   The Alchemist&#x27;s Workshop</pre></td><td><pre>   연금술사의 공방</pre></td><td>26 / 31</td><td>11</td></tr>
<tr><td>TWN.shops.021<br>space:7 TWN:9187/a670+5</td><td><pre>       The Crystal Ball</pre></td><td><pre>       수정구</pre></td><td>18 / 18</td><td>10</td></tr>
<tr><td>TWN.shops.022<br>space:6 TWN:9187/a670+6</td><td><pre>      Herbs and Potions</pre></td><td><pre>      약초와 물약</pre></td><td>19 / 25</td><td>12</td></tr>
<tr><td>TWN.shops.023<br>space:5 TWN:9187/a670+7</td><td><pre>     The Unleashed Spell</pre></td><td><pre>     풀려난 주문</pre></td><td>21 / 25</td><td>11</td></tr>
<tr><td>TWN.shops.024<br>indent, space:5 TWN:9187/a720+0</td><td><pre>  The Armour Shoppe of Lord<br>      Eldric D&#x27;Charbonneux</pre></td><td><pre>  엘드릭 드 샤르보뇌 경의<br>      갑옷 상점</pre></td><td>50 / 65</td><td>15</td></tr>
<tr><td>TWN.shops.025<br>space:8 TWN:9187/a720+1</td><td><pre>        Max&#x27;s Armoury</pre></td><td><pre>        맥스의 무기고</pre></td><td>15 / 28</td><td>15</td></tr>
<tr><td>TWN.shops.026<br>space:8 TWN:9187/a720+2</td><td><pre>        The Iron Fist</pre></td><td><pre>        강철 주먹</pre></td><td>15 / 22</td><td>13</td></tr>
<tr><td>TWN.shops.027<br>space:5 TWN:9187/a720+3</td><td><pre>     The Hammer -n- Anvil</pre></td><td><pre>     망치와 모루</pre></td><td>22 / 25</td><td>11</td></tr>
<tr><td>TWN.shops.028<br> TWN:9187/a720+4</td><td><pre>Defense Specialties, Unlimited</pre></td><td><pre>무한 방어 전문점</pre></td><td>30 / 23</td><td>9</td></tr>
<tr><td>TWN.shops.029<br>space:8 TWN:9187/a720+5</td><td><pre>        The Armour Bin</pre></td><td><pre>        갑옷 창고</pre></td><td>16 / 22</td><td>13</td></tr>
<tr><td>TWN.shops.030<br>space:5 TWN:9187/a720+6</td><td><pre>     Protective Products</pre></td><td><pre>     방호 용품점</pre></td><td>21 / 25</td><td>11</td></tr>
<tr><td>TWN.shops.031<br>space:5 TWN:9187/a720+7</td><td><pre>     Custom Armour Works</pre></td><td><pre>     맞춤 갑옷 공방</pre></td><td>21 / 29</td><td>13</td></tr>
<tr><td>TWN.shops.032<br>space:3 TWN:9187/a7de+0</td><td><pre>   Naughty Nomaan&#x27;s Weapons</pre></td><td><pre>   악동 노만의 무기점</pre></td><td>26 / 35</td><td>13</td></tr>
<tr><td>TWN.shops.033<br>space:6 TWN:9187/a7de+1</td><td><pre>      The Tempered Steel</pre></td><td><pre>      담금질한 강철</pre></td><td>20 / 28</td><td>13</td></tr>
<tr><td>TWN.shops.034<br>space:7 TWN:9187/a7de+2</td><td><pre>       The Razor&#x27;s Edge</pre></td><td><pre>       면도날</pre></td><td>18 / 18</td><td>10</td></tr>
<tr><td>TWN.shops.035<br>space:6 TWN:9187/a7de+3</td><td><pre>      The Polished Hilt</pre></td><td><pre>      빛나는 칼자루</pre></td><td>19 / 28</td><td>13</td></tr>
<tr><td>TWN.shops.036<br>space:7 TWN:9187/a7de+4</td><td><pre>       The Bloody Blade</pre></td><td><pre>       피 묻은 칼날</pre></td><td>18 / 26</td><td>14</td></tr>
<tr><td>TWN.shops.037<br>space:8 TWN:9187/a7de+5</td><td><pre>        The Duelo Shop</pre></td><td><pre>        결투 상점</pre></td><td>16 / 22</td><td>13</td></tr>
<tr><td>TWN.shops.038<br>space:7 TWN:9187/a7de+6</td><td><pre>       Weaponry Supply</pre></td><td><pre>       무기 보급소</pre></td><td>17 / 25</td><td>13</td></tr>
<tr><td>TWN.shops.039<br>space:5 TWN:9187/a7de+7</td><td><pre>     Cold Steel Creations</pre></td><td><pre>     차가운 강철 공방</pre></td><td>22 / 32</td><td>14</td></tr>
<tr><td>TWN.shops.040<br>space:3, indent, space:11 TWN:9187/a87a+0</td><td><pre>   Little Karelia&#x27;s Finnish<br>            Grocery</pre></td><td><pre>   작은 카렐리야의 핀란드<br>            식료품점</pre></td><td>36 / 71</td><td>16</td></tr>
<tr><td>TWN.shops.041<br>space:4 TWN:9187/a87a+1</td><td><pre>    Adventurer Supply Post</pre></td><td><pre>    모험가 보급소</pre></td><td>24 / 28</td><td>11</td></tr>
<tr><td>TWN.shops.042<br>space:8 TWN:9187/a87a+2</td><td><pre>        The Brown Bag</pre></td><td><pre>        갈색 봉지</pre></td><td>15 / 22</td><td>13</td></tr>
<tr><td>TWN.shops.043<br>space:10 TWN:9187/a87a+3</td><td><pre>          The Market</pre></td><td><pre>          시장</pre></td><td>12 / 16</td><td>12</td></tr>
<tr><td>TWN.shops.044<br>space:4 TWN:9187/a87a+4</td><td><pre>    Fresh Food Marketplace</pre></td><td><pre>    신선 식품 시장</pre></td><td>24 / 29</td><td>12</td></tr>
<tr><td>TWN.shops.045<br>space:6 TWN:9187/a87a+5</td><td><pre>      Rations Unlimited</pre></td><td><pre>      무한 식량</pre></td><td>19 / 22</td><td>11</td></tr>
<tr><td>TWN.shops.046<br>space:4 TWN:9187/a87a+6</td><td><pre>    Fast Fresh Foodmarket</pre></td><td><pre>    신속 신선 식품점</pre></td><td>23 / 32</td><td>13</td></tr>
<tr><td>TWN.shops.047<br>space:3 TWN:9187/a87a+7</td><td><pre>   Exploration Provisioners</pre></td><td><pre>   탐험 식량 보급소</pre></td><td>26 / 32</td><td>12</td></tr>
<tr><td>TWN.drops.000<br> TWN:8cf4/8e5e+0</td><td><pre>nothing</pre></td><td><pre>없음</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>TWN.drops.001<br> TWN:8cf4/8e5e+1</td><td><pre>pence</pre></td><td><pre>펜스</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TWN.drops.002<br> TWN:8cf4/8e5e+2</td><td><pre>weapon:</pre></td><td><pre>무기:</pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>TWN.drops.003<br> TWN:8cf4/8e5e+3</td><td><pre>armour:</pre></td><td><pre>갑옷:</pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>TWN.people.000<br> TWN:8bda/a942+0 TWN:9835/a942+0</td><td><pre>King</pre></td><td><pre>왕</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>TWN.people.001<br> TWN:8bda/a942+1 TWN:9835/a942+1</td><td><pre>Merchant</pre></td><td><pre>상인</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>TWN.people.002<br> TWN:8bda/a942+2 TWN:9835/a942+2</td><td><pre>Princess</pre></td><td><pre>공주</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>TWN.people.003<br> TWN:8bda/a942+3 TWN:9835/a942+3</td><td><pre>Guard</pre></td><td><pre>경비병</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>TWN.people.004<br> TWN:8bda/a942+4 TWN:9835/a942+4</td><td><pre>Jester</pre></td><td><pre>광대</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>TWN.people.005<br> TWN:8bda/a942+5 TWN:9835/a942+5</td><td><pre>Wench</pre></td><td><pre>술집 아가씨</pre></td><td>5 / 16</td><td>6</td></tr>
<tr><td>TWN.alternate.000<br> TWN:8965/a967+0</td><td><pre>Lecher</pre></td><td><pre>호색한</pre></td><td>6 / 9</td><td>3</td></tr>
<tr><td>TWN.inline.8aca<br></td><td><pre>Blocked</pre></td><td><pre>막혔다</pre></td><td>8 / 9</td><td>3</td></tr>
<tr><td>TWN.inline.8afb<br></td><td><pre>with </pre></td><td><pre>무기: </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>TWN.inline.8b1e<br></td><td><pre>: </pre></td><td><pre>: </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.8b49<br></td><td><pre>Nothing</pre></td><td><pre>아무것도 없다</pre></td><td>8 / 19</td><td>7</td></tr>
<tr><td>TWN.inline.8ba4<br></td><td><pre>Missed!</pre></td><td><pre>빗나갔다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>TWN.inline.8bd0<br></td><td><pre>Hit </pre></td><td><pre>명중: </pre></td><td>5 / 8</td><td>4</td></tr>
<tr><td>TWN.inline.8bdf<br></td><td><pre>! </pre></td><td><pre>! </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.8c26<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>TWN.inline.8c40<br></td><td><pre>Killed!</pre></td><td><pre>처치했다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>TWN.inline.8c9f<br></td><td><pre>-- Hmmmm... no effect?</pre></td><td><pre>-- 흠... 효과가 없나?</pre></td><td>23 / 27</td><td>15</td></tr>
<tr><td>TWN.inline.8cbe<br></td><td><pre> Pence,Weapon,Armour: </pre></td><td><pre> P펜스,W무기,A갑옷: </pre></td><td>23 / 26</td><td>14</td></tr>
<tr><td>TWN.inline.8d0a<br>indent</td><td><pre><br> How much? </pre></td><td><pre><br> 얼마나? </pre></td><td>12 / 19</td><td>6</td></tr>
<tr><td>TWN.inline.8d33<br>indent</td><td><pre><br> Thou hast not that much!</pre></td><td><pre><br> 그만큼은 없다!</pre></td><td>26 / 28</td><td>9</td></tr>
<tr><td>TWN.inline.8d71<br>indent</td><td><pre><br> Ok!</pre></td><td><pre><br> 좋다!</pre></td><td>5 / 15</td><td>4</td></tr>
<tr><td>TWN.inline.8dc4<br>indent</td><td><pre><br> Shazam!</pre></td><td><pre><br> 샤잠!</pre></td><td>9 / 15</td><td>4</td></tr>
<tr><td>TWN.inline.8de7<br>indent</td><td><pre><br> Alakazot!</pre></td><td><pre><br> 알라카조트!</pre></td><td>11 / 24</td><td>7</td></tr>
<tr><td>TWN.inline.8ec6<br>glyph:0e, glyph:18 x=15 y=0</td><td><pre>◆ Drop ◆</pre></td><td><pre>◆ 버리기 ◆</pre></td><td>9 / 31</td><td>7</td></tr>
<tr><td>TWN.inline.8eec<br>key:item x=13 y=None</td><td><pre>a) </pre></td><td><pre>a) </pre></td><td>4 / 12</td><td>3</td></tr>
<tr><td>TWN.inline.8f29<br></td><td><pre>none</pre></td><td><pre>없음</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TWN.inline.8f3f<br></td><td><pre> what</pre></td><td><pre> 무엇을?</pre></td><td>6 / 11</td><td>5</td></tr>
<tr><td>TWN.inline.8f4f<br>indent</td><td><pre> is<br> only allowed outdoors!</pre></td><td><pre> 동작은<br> 야외에서만 가능하다!</pre></td><td>27 / 47</td><td>12</td></tr>
<tr><td>TWN.inline.8f99<br>indent</td><td><pre><br> Nothing here</pre></td><td><pre><br> 여긴 아무것도 없다</pre></td><td>14 / 34</td><td>11</td></tr>
<tr><td>TWN.inline.8fc6<br>indent</td><td><pre><br> Oh no! Thou wert caught!</pre></td><td><pre><br> 이런! 들켰다!</pre></td><td>26 / 26</td><td>9</td></tr>
<tr><td>TWN.inline.8fe9<br>indent, indent</td><td><pre><br> Thou dost find<br> </pre></td><td><pre><br> 발견했다!<br> </pre></td><td>17 / 29</td><td>6</td></tr>
<tr><td>TWN.inline.9035<br></td><td><pre> bags of food!</pre></td><td><pre> 자루의 식량!</pre></td><td>15 / 18</td><td>8</td></tr>
<tr><td>TWN.call.9071<br></td><td><pre>a</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>TWN.call.9080<br></td><td><pre>n</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>TWN.inline.9098<br>indent</td><td><pre><br> None will talk to thee!</pre></td><td><pre><br> 아무도 말을 섞으려 하지 않는다!</pre></td><td>25 / 52</td><td>19</td></tr>
<tr><td>TWN.inline.90d0<br>indent</td><td><pre><br> Thou art not by a counter!</pre></td><td><pre><br> 계산대 옆으로 가시오!</pre></td><td>28 / 38</td><td>13</td></tr>
<tr><td>TWN.inline.90f0<br></td><td><pre>-Buy, Sell: </pre></td><td><pre>-구입(B), 판매(S): </pre></td><td>13 / 23</td><td>15</td></tr>
<tr><td>TWN.inline.9112<br></td><td><pre>-none</pre></td><td><pre>-없음</pre></td><td>6 / 7</td><td>3</td></tr>
<tr><td>TWN.inline.911e<br></td><td><pre>-Buy: </pre></td><td><pre>-구입: </pre></td><td>7 / 9</td><td>5</td></tr>
<tr><td>TWN.inline.913d<br></td><td><pre>-Sell: </pre></td><td><pre>-판매: </pre></td><td>8 / 9</td><td>5</td></tr>
<tr><td>TWN.inline.919f<br></td><td><pre>) </pre></td><td><pre>) </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.91b1<br></td><td><pre>- </pre></td><td><pre>- </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.9244<br></td><td><pre>nothing</pre></td><td><pre>없음</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>TWN.inline.926f<br>indent, number:price, indent, indent, space:6</td><td><pre><br>  Packs of 10 food cost X pence<br>   each.  How many dost thou<br>       wish to purchase?</pre></td><td><pre><br>  식량 열 개들이 한 묶음에 9펜스요.<br>  몇 묶음이나<br>       사시겠소?</pre></td><td>80 / 123</td><td>22</td></tr>
<tr><td>TWN.inline.9371<br></td><td><pre> packs food</pre></td><td><pre> 묶음의 식량</pre></td><td>12 / 17</td><td>7</td></tr>
<tr><td>TWN.inline.93eb<br></td><td><pre>) </pre></td><td><pre>) </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.93fd<br></td><td><pre>- </pre></td><td><pre>- </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.949e<br></td><td><pre>) </pre></td><td><pre>) </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.94b0<br></td><td><pre>- </pre></td><td><pre>- </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.94f1<br>indent, space:4</td><td><pre><br>     Thou hast no weaponry!</pre></td><td><pre><br>     무기가 하나도 없소!</pre></td><td>26 / 44</td><td>16</td></tr>
<tr><td>TWN.inline.95b9<br></td><td><pre>) </pre></td><td><pre>) </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.95cb<br></td><td><pre>- </pre></td><td><pre>- </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.965d<br>space:7, indent, indent, space:3, indent, space:5</td><td><pre>       Thou art broke!<br> <br>    Come back when thou hast<br>      some money to spend.</pre></td><td><pre>       빈털터리시군!<br> <br>    쓸 돈이 좀 생기거든<br>      다시 오시오.</pre></td><td>69 / 114</td><td>15</td></tr>
<tr><td>TWN.inline.96b8<br>indent, space:2, indent, indent, space:3</td><td><pre><br>   The tavern keeper sayeth:<br> <br>    Here, have a cold one!</pre></td><td><pre><br>   주점 주인이 말한다.<br> <br>    자, 시원하게 한잔하시오!</pre></td><td>55 / 103</td><td>18</td></tr>
<tr><td>TWN.inline.96fc<br> x=15 y=23</td><td><pre>ale</pre></td><td><pre>맥주</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>TWN.inline.9728<br>space:3, indent, indent, space:5, indent, space:7</td><td><pre>   Thou hast been seduced!<br> <br>      After a long night,<br>        thou art back.</pre></td><td><pre>   유혹에 넘어갔다!<br> <br>      기나긴 밤을 보내고<br>        돌아왔다.</pre></td><td>66 / 113</td><td>16</td></tr>
<tr><td>TWN.inline.978d<br>space:6, indent</td><td><pre>      Thou had best know<br> </pre></td><td><pre>      이건 알아 두시오.<br> </pre></td><td>22 / 41</td><td>16</td></tr>
<tr><td>TWN.inline.97c2<br>space:5, indent, space:5, indent, space:4, indent, space:6</td><td><pre>     about space travel!<br>      Thou must destroy at<br>     least 20 enemy vessels<br>       to become an ace!</pre></td><td><pre>     우주여행을 할 때는 말이오!<br>      적어도 적 함선<br>      20척을 격파해야<br>       에이스가 된다오!</pre></td><td>90 / 162</td><td>20</td></tr>
<tr><td>TWN.inline.9820<br>space:5</td><td><pre>     to watch the </pre></td><td><pre>     경계할 사람은 </pre></td><td>16 / 29</td><td>13</td></tr>
<tr><td>TWN.inline.983f<br>indent, indent, indent, space:5</td><td><pre> that the princess will give<br>  great reward to the one who<br> rescues her, and an extra gift<br>      to an 8th level ace!</pre></td><td><pre> 공주를 구하는 자는 큰 상을 받소.<br>  레벨 8 에이스라면 공주가<br> 특별한 선물도 하나 더<br>      준다더군!</pre></td><td>112 / 157</td><td>20</td></tr>
<tr><td>TWN.inline.98b3<br></td><td><pre>  thou must go back in time.</pre></td><td><pre>  과거로 돌아가야 하오.</pre></td><td>29 / 32</td><td>14</td></tr>
<tr><td>TWN.inline.98d4<br>space:5, indent, space:8</td><td><pre>     thou should destroy<br>         the evil gem!</pre></td><td><pre>     사악한 보석을<br>         파괴해야 하오!</pre></td><td>38 / 65</td><td>17</td></tr>
<tr><td>TWN.inline.98fe<br>indent</td><td><pre>  that many lakes and ponds<br>  have strong magical powers!</pre></td><td><pre>  호수와 연못 중에는<br>  강한 마력이 깃든 곳이 많소!</pre></td><td>57 / 75</td><td>18</td></tr>
<tr><td>TWN.inline.993b<br>space:5</td><td><pre>     this is a great game!</pre></td><td><pre>     이건 참 멋진 게임이오!</pre></td><td>24 / 40</td><td>18</td></tr>
<tr><td>TWN.inline.9957<br>indent, indent, indent, indent, space:10</td><td><pre>  that over 1000 years ago,<br> Mondain the Wizard created an<br>  evil gem.  With this gem, he<br>   is immortal and cannot be<br>           defeated.</pre></td><td><pre>  천 년도 더 전에 마법사 몬데인이<br> 사악한 보석을 만들었소. 그 보석으로<br>  불멸의 몸이 되었으니 그 누구도<br>  이제 그를 이길 수<br>           없다오.</pre></td><td>128 / 217</td><td>21</td></tr>
<tr><td>TWN.inline.99e4<br>indent, indent, space:3, indent, indent, indent, indent</td><td><pre>The quest of --Ultima-- is to<br>  traverse the lands in search<br>    of a time machine.  Upon<br>  finding such a device, thou<br> should go back in time to the<br>  days before Mondain created<br> the evil gem and destroy him.</pre></td><td><pre>울티마에서 그대가 할 일은<br>  온 세상을 돌며<br>    시간 여행선을 찾는 것이오.<br>  그걸 찾거든 과거로 돌아가시오.<br> 몬데인이 사악한 보석을 만들기<br>  전으로 가서 그자를<br> 쓰러뜨려야 하오.</pre></td><td>205 / 287</td><td>19</td></tr>
<tr><td>TWN.inline.9af0<br>space:6</td><td><pre>      Closed for the day</pre></td><td><pre>      오늘은 영업이 끝났소</pre></td><td>21 / 38</td><td>17</td></tr>
<tr><td>TWN.inline.9b16<br>space:7</td><td><pre>       a) Horse   - </pre></td><td><pre>       a) 말    - </pre></td><td>16 / 21</td><td>17</td></tr>
<tr><td>TWN.inline.9b2e<br>space:7</td><td><pre>       b) Cart    - </pre></td><td><pre>       b) 수레   - </pre></td><td>16 / 23</td><td>17</td></tr>
<tr><td>TWN.inline.9b4b<br>space:7</td><td><pre>       c) Raft    - </pre></td><td><pre>       c) 뗏목   - </pre></td><td>16 / 23</td><td>17</td></tr>
<tr><td>TWN.inline.9b63<br>space:7</td><td><pre>       d) Frigate - </pre></td><td><pre>       d) 호위함  - </pre></td><td>16 / 25</td><td>17</td></tr>
<tr><td>TWN.inline.9b96<br>space:7</td><td><pre>       e) Air Car - </pre></td><td><pre>       e) 비행차  - </pre></td><td>16 / 25</td><td>17</td></tr>
<tr><td>TWN.inline.9bb3<br>space:7</td><td><pre>       f) Shuttle - </pre></td><td><pre>       f) 왕복선  - </pre></td><td>16 / 25</td><td>17</td></tr>
<tr><td>TWN.inline.9c7d<br></td><td><pre>) </pre></td><td><pre>) </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.9c8f<br></td><td><pre>- </pre></td><td><pre>- </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TWN.inline.9cc2<br>indent</td><td><pre><br>  Thou hast no armour to sell!</pre></td><td><pre><br>  팔 만한 갑옷이 없소!</pre></td><td>31 / 37</td><td>14</td></tr>
<tr><td>TWN.inline.9d5c<br>indent, space:4</td><td><pre><br>     Used food?  No thanks!</pre></td><td><pre><br>     먹다 남은 음식? 사양하오!</pre></td><td>26 / 52</td><td>20</td></tr>
<tr><td>TWN.inline.9d7f<br>indent, space:3, indent, space:9</td><td><pre><br>    Sorry, we don&#x27;t deal in<br>          used stuff.</pre></td><td><pre><br>    미안하지만 중고품은<br>          취급하지 않소.</pre></td><td>41 / 82</td><td>18</td></tr>
<tr><td>TWN.inline.9db1<br>indent, space:5</td><td><pre><br>      We don&#x27;t buy spells!</pre></td><td><pre><br>      주문은 사지 않소!</pre></td><td>24 / 41</td><td>16</td></tr>
<tr><td>TWN.inline.9dd2<br>indent, space:3, indent, space:10</td><td><pre><br>    We have plenty of booze<br>           already!</pre></td><td><pre><br>    술이라면 이미<br>           넘쳐난다오!</pre></td><td>38 / 70</td><td>17</td></tr>
<tr><td>TWN.inline.9e3e<br>space:11</td><td><pre>           Sold!</pre></td><td><pre>           팔렸소!</pre></td><td>8 / 20</td><td>15</td></tr>
<tr><td>TWN.inline.9e4d<br>space:11</td><td><pre>           Done!</pre></td><td><pre>           됐소!</pre></td><td>8 / 17</td><td>14</td></tr>
<tr><td>TWN.inline.9e5c<br></td><td><pre>  Thou canst not afford it!   </pre></td><td><pre>  돈이 모자라오!   </pre></td><td>31 / 25</td><td>13</td></tr>
<tr><td>TWN.inline.9ef5<br></td><td><pre> what</pre></td><td><pre> 무엇을?</pre></td><td>6 / 11</td><td>5</td></tr>
<tr><td>TWN.inline.9fe2<br>indent, indent</td><td><pre><br> Attacked by guard!<br> </pre></td><td><pre><br> 경비병이 공격한다!<br> </pre></td><td>21 / 42</td><td>11</td></tr>
<tr><td>TWN.inline.a01c<br></td><td><pre>Missed!</pre></td><td><pre>빗나갔다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>TWN.inline.a040<br></td><td><pre>Hit... </pre></td><td><pre>명중... </pre></td><td>8 / 10</td><td>6</td></tr>
<tr><td>TWN.inline.a055<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>TWN.inline.a0c1<br>indent, indent</td><td><pre><br> Iolo the Bard sings:<br> Ho eyoh he hum!</pre></td><td><pre><br> 음유시인 이올로가 노래한다.<br> 호 에요 헤 흠!</pre></td><td>38 / 74</td><td>16</td></tr>
<tr><td>TWN.inline.a11d<br>indent</td><td><pre><br> Iolo stole something!</pre></td><td><pre><br> 이올로가 뭔가 훔쳤다!</pre></td><td>23 / 38</td><td>13</td></tr>
<tr><td>TWN.inline.a194<br>indent x=0 y=23</td><td><pre><br> the city of </pre></td><td><pre><br> 도시 </pre></td><td>14 / 15</td><td>4</td></tr>
<tr><td>TWN.inline.a318<br></td><td><pre>0</pre></td><td><pre>0</pre></td><td>2 / 1</td><td>1</td></tr>
</table>

## CAS

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>CAS.court.000<br> CAS:8d3b/9e3f+0</td><td><pre>King</pre></td><td><pre>왕</pre></td><td>4 / 3</td><td>1</td></tr>
<tr><td>CAS.court.001<br> CAS:8d3b/9e3f+1</td><td><pre>Merchant</pre></td><td><pre>상인</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>CAS.court.002<br> CAS:8d3b/9e3f+2</td><td><pre>Princess</pre></td><td><pre>공주</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>CAS.court.003<br> CAS:8d3b/9e3f+3</td><td><pre>Guard</pre></td><td><pre>경비병</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>CAS.court.004<br> CAS:8d3b/9e3f+4</td><td><pre>Jester</pre></td><td><pre>광대</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>CAS.court.005<br> CAS:8d3b/9e3f+5</td><td><pre>Wench</pre></td><td><pre>술집 아가씨</pre></td><td>5 / 16</td><td>6</td></tr>
<tr><td>CAS.court.006<br> CAS:8aea/9e63+0</td><td><pre> Cassandra</pre></td><td><pre> 카산드라</pre></td><td>10 / 13</td><td>5</td></tr>
<tr><td>CAS.court.007<br> CAS:8aea/9e63+1</td><td><pre>   Marsha</pre></td><td><pre>   마샤</pre></td><td>9 / 9</td><td>5</td></tr>
<tr><td>CAS.court.008<br> CAS:8aea/9e63+2</td><td><pre>   Donna</pre></td><td><pre>   도나</pre></td><td>8 / 9</td><td>5</td></tr>
<tr><td>CAS.court.009<br> CAS:8aea/9e63+3</td><td><pre>  Melissa</pre></td><td><pre>  멜리사</pre></td><td>9 / 11</td><td>5</td></tr>
<tr><td>CAS.court.010<br> CAS:8aea/9e63+4</td><td><pre>    Beth</pre></td><td><pre>    베스</pre></td><td>8 / 10</td><td>6</td></tr>
<tr><td>CAS.court.011<br> CAS:8aea/9e63+5</td><td><pre>    Lori</pre></td><td><pre>    로리</pre></td><td>8 / 10</td><td>6</td></tr>
<tr><td>CAS.court.012<br> CAS:8aea/9e63+6</td><td><pre>   Julia</pre></td><td><pre>   줄리아</pre></td><td>8 / 12</td><td>6</td></tr>
<tr><td>CAS.court.013<br> CAS:8aea/9e63+7</td><td><pre>   Dianne</pre></td><td><pre>   다이앤</pre></td><td>9 / 12</td><td>6</td></tr>
<tr><td>CAS.drops.000<br> CAS:8e91/8ff3+0</td><td><pre>nothing</pre></td><td><pre>없음</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>CAS.drops.001<br> CAS:8e91/8ff3+1</td><td><pre>pence</pre></td><td><pre>펜스</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>CAS.drops.002<br> CAS:8e91/8ff3+2</td><td><pre>weapon:</pre></td><td><pre>무기:</pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>CAS.drops.003<br> CAS:8e91/8ff3+3</td><td><pre>armour:</pre></td><td><pre>갑옷:</pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>CAS.inline.8ac4<br>indent, indent</td><td><pre><br>  Thou hast saved the Princess<br> </pre></td><td><pre><br>  공주를 구했다! 그 이름은<br> </pre></td><td>32 / 51</td><td>16</td></tr>
<tr><td>CAS.inline.8aef<br>indent, indent, space:6, indent, indent</td><td><pre>.  She giveth thee<br>   500 hit points, pence and<br>       experience points.<br> <br> </pre></td><td><pre>. 공주가 보답으로<br>   생명력과 펜스, 경험치를<br>       각각 500씩 주었다.<br> <br> </pre></td><td>70 / 124</td><td>19</td></tr>
<tr><td>CAS.inline.8b7b<br>indent, indent, indent</td><td><pre>  She informs thee that thou<br> art now ready for time travel,<br>    and that there is a time<br>  machine far to the northwest!</pre></td><td><pre>  공주가 말한다. 이제 그대는<br> 시간 여행을 떠날 준비가 되었고<br>    저 멀리 북서쪽에<br>  시간 여행선이 있다고!</pre></td><td>119 / 163</td><td>18</td></tr>
<tr><td>CAS.inline.8c1b<br></td><td><pre>Blocked</pre></td><td><pre>막혔다</pre></td><td>8 / 9</td><td>3</td></tr>
<tr><td>CAS.inline.8c56<br></td><td><pre>with </pre></td><td><pre>무기: </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>CAS.inline.8c79<br></td><td><pre>: </pre></td><td><pre>: </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>CAS.inline.8ca4<br></td><td><pre>Pass</pre></td><td><pre>대기</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>CAS.inline.8cfc<br></td><td><pre>Missed!</pre></td><td><pre>빗나갔다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>CAS.inline.8d31<br></td><td><pre>Hit </pre></td><td><pre>명중: </pre></td><td>5 / 8</td><td>4</td></tr>
<tr><td>CAS.inline.8d40<br></td><td><pre>! </pre></td><td><pre>! </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>CAS.inline.8d8e<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>CAS.inline.8da8<br></td><td><pre>Killed!</pre></td><td><pre>처치했다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>CAS.inline.8dc8<br>indent</td><td><pre><br> Thou hast found a key!</pre></td><td><pre><br> 열쇠를 찾았다!</pre></td><td>24 / 28</td><td>9</td></tr>
<tr><td>CAS.inline.8e3c<br></td><td><pre>-- Hmmmm... no effect?</pre></td><td><pre>-- 흠... 효과가 없나?</pre></td><td>23 / 27</td><td>15</td></tr>
<tr><td>CAS.inline.8e5b<br></td><td><pre> Pence,Weapon,Armour: </pre></td><td><pre> P펜스,W무기,A갑옷: </pre></td><td>23 / 26</td><td>14</td></tr>
<tr><td>CAS.inline.8ea7<br>indent</td><td><pre><br> How much? </pre></td><td><pre><br> 얼마나? </pre></td><td>12 / 19</td><td>6</td></tr>
<tr><td>CAS.inline.8ed0<br>indent</td><td><pre><br> Thou dost not have so much!</pre></td><td><pre><br> 그만큼은 없다!</pre></td><td>29 / 28</td><td>9</td></tr>
<tr><td>CAS.inline.8f15<br>indent</td><td><pre><br> Ok!</pre></td><td><pre><br> 좋다!</pre></td><td>5 / 15</td><td>4</td></tr>
<tr><td>CAS.inline.8f1f<br>indent</td><td><pre><br> Shazam!</pre></td><td><pre><br> 샤잠!</pre></td><td>9 / 15</td><td>4</td></tr>
<tr><td>CAS.inline.905b<br>glyph:0e, glyph:18 x=15 y=0</td><td><pre>◆ Drop ◆</pre></td><td><pre>◆ 버리기 ◆</pre></td><td>9 / 31</td><td>7</td></tr>
<tr><td>CAS.inline.9081<br>key:item x=13 y=None</td><td><pre>a) </pre></td><td><pre>a) </pre></td><td>4 / 12</td><td>3</td></tr>
<tr><td>CAS.inline.90be<br></td><td><pre>none</pre></td><td><pre>없음</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>CAS.inline.90e7<br>indent</td><td><pre><br> Nothing here</pre></td><td><pre><br> 여긴 아무것도 없다</pre></td><td>14 / 34</td><td>11</td></tr>
<tr><td>CAS.inline.9102<br>indent, indent</td><td><pre><br> Thou hast not the king&#x27;s<br> permission!</pre></td><td><pre><br> 왕의 허락을<br> 받지 못했다!</pre></td><td>38 / 49</td><td>8</td></tr>
<tr><td>CAS.inline.9138<br>indent</td><td><pre> is<br> only allowed outdoors!</pre></td><td><pre> 동작은<br> 야외에서만 가능하다!</pre></td><td>27 / 47</td><td>12</td></tr>
<tr><td>CAS.inline.9182<br>indent</td><td><pre><br> Nothing here</pre></td><td><pre><br> 여긴 아무것도 없다</pre></td><td>14 / 34</td><td>11</td></tr>
<tr><td>CAS.inline.91af<br>indent</td><td><pre><br> Oh no! Thou wert caught!</pre></td><td><pre><br> 이런! 들켰다!</pre></td><td>26 / 26</td><td>9</td></tr>
<tr><td>CAS.inline.91d2<br>indent, indent</td><td><pre><br> Thou dost find<br> </pre></td><td><pre><br> 발견했다!<br> </pre></td><td>17 / 29</td><td>6</td></tr>
<tr><td>CAS.inline.921e<br></td><td><pre> bags of food!</pre></td><td><pre> 자루의 식량!</pre></td><td>15 / 18</td><td>8</td></tr>
<tr><td>CAS.call.925a<br></td><td><pre>a</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>CAS.call.9269<br></td><td><pre>n</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>CAS.inline.927c<br></td><td><pre> with King</pre></td><td><pre> 상대: 왕</pre></td><td>11 / 12</td><td>6</td></tr>
<tr><td>CAS.inline.9295<br>indent</td><td><pre><br> He is not here!</pre></td><td><pre><br> 왕이 여기 없다!</pre></td><td>17 / 29</td><td>10</td></tr>
<tr><td>CAS.inline.92af<br>indent</td><td><pre><br> He rejects thine offer!</pre></td><td><pre><br> 왕이 제안을 거절했다!</pre></td><td>25 / 38</td><td>13</td></tr>
<tr><td>CAS.inline.92d7<br>indent, indent</td><td><pre><br> Dost thou offer pence<br> or service: </pre></td><td><pre><br> 무엇을 바치겠는가?<br> 펜스(P), 봉사(S): </pre></td><td>36 / 64</td><td>15</td></tr>
<tr><td>CAS.inline.930e<br></td><td><pre>neither</pre></td><td><pre>어느 쪽도 아니다</pre></td><td>8 / 23</td><td>9</td></tr>
<tr><td>CAS.inline.931a<br>indent</td><td><pre>pence<br> How much? </pre></td><td><pre>펜스<br> 얼마나? </pre></td><td>17 / 25</td><td>6</td></tr>
<tr><td>CAS.inline.9348<br>indent</td><td><pre><br> Thou hast not that much!</pre></td><td><pre><br> 그만큼은 없다!</pre></td><td>26 / 28</td><td>9</td></tr>
<tr><td>CAS.inline.9397<br>indent, indent</td><td><pre><br> In return I give unto<br> thee </pre></td><td><pre><br> 그 보답으로 그대에게<br> 생명력 </pre></td><td>29 / 55</td><td>12</td></tr>
<tr><td>CAS.inline.93c3<br></td><td><pre> hit points!</pre></td><td><pre> 점을 주노라!</pre></td><td>13 / 18</td><td>8</td></tr>
<tr><td>CAS.inline.93fb<br></td><td><pre>service</pre></td><td><pre>봉사</pre></td><td>8 / 6</td><td>2</td></tr>
<tr><td>CAS.inline.940e<br>indent, indent</td><td><pre><br> Thou art on a quest<br> for me already!</pre></td><td><pre><br> 그대는 이미 나를 위해<br> 임무를 수행 중이네!</pre></td><td>37 / 73</td><td>13</td></tr>
<tr><td>CAS.inline.9447<br>line, line x=7 y=7</td><td><pre>Go forth and find<br><br></pre></td><td><pre>떠나서 이곳을 찾게나.<br><br></pre></td><td>20 / 42</td><td>12</td></tr>
<tr><td>CAS.inline.947e<br>line, line, space:6, line, space:6</td><td><pre><br><br>      Do not return until<br>      thy quest is done!</pre></td><td><pre><br><br>      임무를 마치기 전에는<br>      돌아오지 말게!</pre></td><td>45 / 85</td><td>17</td></tr>
<tr><td>CAS.inline.94b4<br>line, line x=7 y=7</td><td><pre>Go now and kill a<br><br></pre></td><td><pre>가서 이 괴물을 처치하게.<br><br></pre></td><td>20 / 46</td><td>14</td></tr>
<tr><td>CAS.inline.94f2<br>indent</td><td><pre><br> Ah, </pre></td><td><pre><br> 오, </pre></td><td>6 / 13</td><td>4</td></tr>
<tr><td>CAS.inline.94fe<br>indent, indent</td><td><pre>!  Thou hast<br> completed thy quest!<br> </pre></td><td><pre>! 그대가<br> 임무를 완수했군!<br> </pre></td><td>35 / 50</td><td>10</td></tr>
<tr><td>CAS.inline.952b<br>indent, indent</td><td><pre><br> For this I will give thee<br> </pre></td><td><pre><br> 보상으로 그대의 힘을<br> </pre></td><td>28 / 45</td><td>12</td></tr>
<tr><td>CAS.inline.9568<br></td><td><pre> point</pre></td><td><pre>점</pre></td><td>7 / 3</td><td>1</td></tr>
<tr><td>CAS.call.957a<br></td><td><pre>s</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>CAS.inline.957d<br></td><td><pre> of strength.</pre></td><td><pre> 높여 주노라.</pre></td><td>14 / 18</td><td>8</td></tr>
<tr><td>CAS.inline.959d<br>indent</td><td><pre>For this I shall tell thee<br> </pre></td><td><pre>보답으로 한 가지 알려 주지.<br> </pre></td><td>28 / 46</td><td>16</td></tr>
<tr><td>CAS.inline.95de<br>indent, indent, indent</td><td><pre>that it requires all four gems<br> to launch a time machine!<br> <br> The king gives thee a red gem.</pre></td><td><pre>시간 여행선을 발진시키려면<br> 네 가지 보석이 모두 필요하네!<br> <br> 왕이 붉은 보석을 건넨다.</pre></td><td>89 / 137</td><td>18</td></tr>
<tr><td>CAS.inline.963e<br>indent, indent, indent, indent</td><td><pre>that the time machine must be<br> used in order to win!<br> <br> The king gives thee a<br> green gem!</pre></td><td><pre>승리하려면 반드시<br> 시간 여행선을 타야 하네!<br> <br> 왕이 그대에게<br> 초록 보석을 건넨다!</pre></td><td>86 / 137</td><td>15</td></tr>
<tr><td>CAS.inline.969b<br>indent, indent, indent, indent</td><td><pre>the princess will help a<br> space ace through time!<br> <br> The king gives thee a<br> blue gem!</pre></td><td><pre>우주의 에이스라면 공주가<br> 시간 여행을 도와줄 걸세!<br> <br> 왕이 그대에게<br> 푸른 보석을 건넨다!</pre></td><td>82 / 147</td><td>15</td></tr>
<tr><td>CAS.inline.96f4<br>indent, indent, indent, indent</td><td><pre>to take nine items from my<br> storerooms - but only nine!<br> <br> The king also gives thee a<br> white gem!</pre></td><td><pre>내 창고에서 물건을 아홉 개 가져가게.<br> 단 아홉 개만일세!<br> <br> 왕이 그대에게<br> 흰 보석도 건넨다!</pre></td><td>94 / 150</td><td>21</td></tr>
<tr><td>CAS.inline.976d<br></td><td><pre> what</pre></td><td><pre> 무엇을?</pre></td><td>6 / 11</td><td>5</td></tr>
<tr><td>CAS.inline.978a<br>indent</td><td><pre><br> Thou hast not </pre></td><td><pre><br> 없다: </pre></td><td>16 / 16</td><td>5</td></tr>
<tr><td>CAS.inline.97a2<br>indent</td><td><pre>the<br> correct</pre></td><td><pre>이 자물쇠에<br> 맞는</pre></td><td>12 / 30</td><td>6</td></tr>
<tr><td>CAS.call.97b6<br></td><td><pre>a</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>CAS.inline.97b9<br></td><td><pre> key!</pre></td><td><pre> 열쇠!</pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>CAS.inline.97de<br>indent</td><td><pre><br> The door is open!</pre></td><td><pre><br> 문이 열렸다!</pre></td><td>19 / 25</td><td>8</td></tr>
<tr><td>CAS.inline.9939<br>indent</td><td><pre> Attacked by guard!<br> </pre></td><td><pre> 경비병이 공격한다!<br> </pre></td><td>21 / 35</td><td>11</td></tr>
<tr><td>CAS.inline.9981<br></td><td><pre>Missed!</pre></td><td><pre>빗나갔다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>CAS.inline.99a6<br></td><td><pre>Hit... </pre></td><td><pre>명중... </pre></td><td>8 / 10</td><td>6</td></tr>
<tr><td>CAS.inline.99bb<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>CAS.inline.9a26<br>indent</td><td><pre> Gwino the Jester sings:<br> I&#x27;ve got the key!</pre></td><td><pre> 광대 귀노가 노래한다.<br> 열쇠는 내게 있지!</pre></td><td>43 / 63</td><td>13</td></tr>
<tr><td>CAS.inline.9a86<br></td><td><pre> The jester stole something!</pre></td><td><pre> 광대가 뭔가 훔쳤다!</pre></td><td>29 / 28</td><td>12</td></tr>
<tr><td>CAS.inline.9c69<br></td><td><pre>0</pre></td><td><pre>0</pre></td><td>2 / 1</td><td>1</td></tr>
</table>

## DNG

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>DNG.dungeon_words.000<br> Up MI.U1:82d0/a538+0</td><td><pre>Forward</pre></td><td><pre>전진</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>DNG.dungeon_words.001<br> Down MI.U1:82d0/a538+1</td><td><pre>Turn around</pre></td><td><pre>뒤로 돌기</pre></td><td>11 / 13</td><td>5</td></tr>
<tr><td>DNG.dungeon_words.002<br> Right MI.U1:82d0/a538+2</td><td><pre>Turn right</pre></td><td><pre>우회전</pre></td><td>10 / 9</td><td>3</td></tr>
<tr><td>DNG.dungeon_words.003<br> Left MI.U1:82d0/a538+3</td><td><pre>Turn left</pre></td><td><pre>좌회전</pre></td><td>9 / 9</td><td>3</td></tr>
<tr><td>DNG.dungeon_words.004<br> DNG:9163/a55d+0</td><td><pre>&quot;APERTUS!&quot;</pre></td><td><pre>&quot;아페르투스!&quot;</pre></td><td>10 / 18</td><td>8</td></tr>
<tr><td>DNG.dungeon_words.005<br> DNG:9163/a55d+1</td><td><pre>&quot;PECUNIA!&quot;</pre></td><td><pre>&quot;페쿠니아!&quot;</pre></td><td>10 / 15</td><td>7</td></tr>
<tr><td>DNG.dungeon_words.006<br> DNG:9163/a55d+2</td><td><pre>&quot;VASTO!&quot;</pre></td><td><pre>&quot;바스토!&quot;</pre></td><td>8 / 12</td><td>6</td></tr>
<tr><td>DNG.dungeon_words.007<br> DNG:9163/a55d+3</td><td><pre>&quot;NUDO!&quot;</pre></td><td><pre>&quot;누도!&quot;</pre></td><td>7 / 9</td><td>5</td></tr>
<tr><td>DNG.dungeon_words.008<br> DNG:9163/a55d+4</td><td><pre>&quot;INFERUS&quot;</pre></td><td><pre>&quot;인페루스&quot;</pre></td><td>9 / 14</td><td>6</td></tr>
<tr><td>DNG.dungeon_words.009<br> DNG:9163/a55d+5</td><td><pre>&quot;ASCENDO&quot;</pre></td><td><pre>&quot;아스켄도&quot;</pre></td><td>9 / 14</td><td>6</td></tr>
<tr><td>DNG.dungeon_words.010<br> DNG:9163/a55d+6</td><td><pre>&quot;DUCIS-EDUCO!&quot;</pre></td><td><pre>&quot;두키스 에두코!&quot;</pre></td><td>14 / 22</td><td>10</td></tr>
<tr><td>DNG.dungeon_words.011<br> DNG:9163/a55d+7</td><td><pre>&quot;STRUXI!&quot;</pre></td><td><pre>&quot;스트룩시!&quot;</pre></td><td>9 / 15</td><td>7</td></tr>
<tr><td>DNG.dungeon_words.012<br> DNG:9163/a55d+8</td><td><pre>&quot;DELIO!&quot;</pre></td><td><pre>&quot;델리오!&quot;</pre></td><td>8 / 12</td><td>6</td></tr>
<tr><td>DNG.dungeon_words.013<br> DNG:9163/a55d+9</td><td><pre>&quot;INTERFICIO!&quot;</pre></td><td><pre>&quot;인테르피키오!&quot;</pre></td><td>13 / 21</td><td>9</td></tr>
<tr><td>DNG.inline.898f<br>glyph:0e x=14 y=0</td><td><pre>◆ Level </pre></td><td><pre>◆ 지하층 </pre></td><td>9 / 21</td><td>6</td></tr>
<tr><td>DNG.inline.89c0<br>glyph:0e, glyph:18 x=15 y=19</td><td><pre>◆ South ◆</pre></td><td><pre>◆ 남쪽 ◆</pre></td><td>10 / 28</td><td>6</td></tr>
<tr><td>DNG.inline.89d0<br>glyph:0e, glyph:18 x=15 y=19</td><td><pre>◆ North ◆</pre></td><td><pre>◆ 북쪽 ◆</pre></td><td>10 / 28</td><td>6</td></tr>
<tr><td>DNG.inline.89e5<br>glyph:0e, glyph:18, glyph:06 x=15 y=19</td><td><pre>◆ West ◆◆</pre></td><td><pre>◆ 서쪽 ◆◆</pre></td><td>10 / 38</td><td>7</td></tr>
<tr><td>DNG.inline.89f5<br>glyph:0e, glyph:18, glyph:06 x=15 y=19</td><td><pre>◆ East ◆◆</pre></td><td><pre>◆ 동쪽 ◆◆</pre></td><td>10 / 38</td><td>7</td></tr>
<tr><td>DNG.inline.8b13<br>indent x=0 y=23</td><td><pre><br> Coffin</pre></td><td><pre><br> 관</pre></td><td>8 / 11</td><td>2</td></tr>
<tr><td>DNG.inline.8be2<br>indent x=0 y=23</td><td><pre><br> Chest</pre></td><td><pre><br> 상자</pre></td><td>7 / 14</td><td>3</td></tr>
<tr><td>DNG.inline.8c1b<br></td><td><pre>Chest</pre></td><td><pre>상자</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>DNG.inline.8ea7<br></td><td><pre> - path blocked!</pre></td><td><pre> - 길이 막혔다!</pre></td><td>17 / 20</td><td>10</td></tr>
<tr><td>DNG.inline.8ed6<br>indent, indent</td><td><pre><br> Thy rope and spikes saved<br> thee from a trap!</pre></td><td><pre><br> 밧줄과 쇠못 덕에<br> 함정을 피했다!</pre></td><td>45 / 59</td><td>10</td></tr>
<tr><td>DNG.inline.8f07<br></td><td><pre> - a trap!</pre></td><td><pre> - 함정이다!</pre></td><td>11 / 16</td><td>8</td></tr>
<tr><td>DNG.inline.8f65<br></td><td><pre>Blocked</pre></td><td><pre>막혔다</pre></td><td>8 / 9</td><td>3</td></tr>
<tr><td>DNG.inline.8f96<br></td><td><pre>with </pre></td><td><pre>무기: </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>DNG.inline.8fb9<br></td><td><pre>Nothing</pre></td><td><pre>아무것도 없다</pre></td><td>8 / 19</td><td>7</td></tr>
<tr><td>DNG.inline.9019<br></td><td><pre>Missed!</pre></td><td><pre>빗나갔다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>DNG.inline.906e<br></td><td><pre>Hit! </pre></td><td><pre>명중! </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>DNG.inline.909d<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>DNG.inline.90b6<br></td><td><pre> killed!</pre></td><td><pre> 처치!</pre></td><td>9 / 8</td><td>4</td></tr>
<tr><td>DNG.inline.90cf<br>indent</td><td><pre><br> Thou hast used up that spell!</pre></td><td><pre><br> 그 주문은 다 썼다!</pre></td><td>31 / 33</td><td>12</td></tr>
<tr><td>DNG.inline.911b<br></td><td><pre> - failed!</pre></td><td><pre> - 실패!</pre></td><td>11 / 10</td><td>6</td></tr>
<tr><td>DNG.inline.913f<br>indent</td><td><pre><br> &quot;POTENTIS-LAUDIS!&quot;</pre></td><td><pre><br> &quot;포텐티스 라우디스!&quot;</pre></td><td>20 / 36</td><td>13</td></tr>
<tr><td>DNG.inline.91a2<br></td><td><pre>Coffin</pre></td><td><pre>관</pre></td><td>7 / 3</td><td>1</td></tr>
<tr><td>DNG.inline.91ac<br></td><td><pre> opened!</pre></td><td><pre> 열림!</pre></td><td>9 / 8</td><td>4</td></tr>
<tr><td>DNG.inline.91cb<br></td><td><pre>Failed!</pre></td><td><pre>실패!</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>DNG.inline.91e8<br></td><td><pre>Chest</pre></td><td><pre>상자</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>DNG.inline.92bb<br></td><td><pre>Ladder created!</pre></td><td><pre>사다리가 생겼다!</pre></td><td>16 / 23</td><td>9</td></tr>
<tr><td>DNG.inline.9303<br></td><td><pre>Teleported!</pre></td><td><pre>순간이동했다!</pre></td><td>12 / 19</td><td>7</td></tr>
<tr><td>DNG.inline.932a<br></td><td><pre>Field created!</pre></td><td><pre>역장이 생겼다!</pre></td><td>15 / 20</td><td>8</td></tr>
<tr><td>DNG.inline.9356<br></td><td><pre>Field destroyed!</pre></td><td><pre>역장이 사라졌다!</pre></td><td>17 / 23</td><td>9</td></tr>
<tr><td>DNG.inline.9393<br></td><td><pre> destroyed!</pre></td><td><pre> 파괴!</pre></td><td>12 / 8</td><td>4</td></tr>
<tr><td>DNG.inline.94c6<br>indent</td><td><pre><br> A quest is completed!</pre></td><td><pre><br> 임무를 완수했다!</pre></td><td>23 / 31</td><td>10</td></tr>
<tr><td>DNG.inline.9536<br>indent</td><td><pre><br> Thou dost find: </pre></td><td><pre><br> 발견한 것: </pre></td><td>18 / 23</td><td>8</td></tr>
<tr><td>DNG.inline.9591<br></td><td><pre> gold</pre></td><td><pre> 금화</pre></td><td>6 / 7</td><td>3</td></tr>
<tr><td>DNG.inline.95b9<br>indent</td><td><pre>,<br> </pre></td><td><pre>,<br> </pre></td><td>3 / 9</td><td>1</td></tr>
<tr><td>DNG.inline.95c4<br></td><td><pre>and </pre></td><td><pre>그리고 </pre></td><td>5 / 10</td><td>4</td></tr>
<tr><td>DNG.inline.95d8<br></td><td><pre> silver</pre></td><td><pre> 은화</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>DNG.inline.95ed<br></td><td><pre>, </pre></td><td><pre>, </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>DNG.inline.95fd<br></td><td><pre>and </pre></td><td><pre>그리고 </pre></td><td>5 / 10</td><td>4</td></tr>
<tr><td>DNG.inline.960b<br></td><td><pre> copper</pre></td><td><pre> 동화</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>DNG.inline.9633<br></td><td><pre> what</pre></td><td><pre> 무엇을?</pre></td><td>6 / 11</td><td>5</td></tr>
<tr><td>DNG.inline.9644<br>indent</td><td><pre><br> Thou must face the ladder!</pre></td><td><pre><br> 사다리를 마주 보고 서야 한다!</pre></td><td>28 / 49</td><td>18</td></tr>
<tr><td>DNG.inline.9673<br></td><td><pre> up to level </pre></td><td><pre> 올라간 층: 지하 </pre></td><td>14 / 23</td><td>11</td></tr>
<tr><td>DNG.inline.96e7<br>indent</td><td><pre><br> Thou dost gain </pre></td><td><pre><br> 생명력 증가: </pre></td><td>17 / 26</td><td>9</td></tr>
<tr><td>DNG.inline.9707<br></td><td><pre> hit points</pre></td><td><pre>점</pre></td><td>12 / 3</td><td>1</td></tr>
<tr><td>DNG.inline.972f<br></td><td><pre> down to level </pre></td><td><pre> 내려간 층: 지하 </pre></td><td>16 / 23</td><td>11</td></tr>
<tr><td>DNG.inline.9768<br></td><td><pre> coffin</pre></td><td><pre> 관</pre></td><td>8 / 4</td><td>2</td></tr>
<tr><td>DNG.inline.97c2<br>indent</td><td><pre><br> Watch out!</pre></td><td><pre><br> 조심하라!</pre></td><td>12 / 21</td><td>6</td></tr>
<tr><td>DNG.inline.9808<br>indent</td><td><pre> is<br> only allowed outdoors!</pre></td><td><pre> 동작은<br> 야외에서만 가능하다!</pre></td><td>27 / 47</td><td>12</td></tr>
<tr><td>DNG.inline.9848<br></td><td><pre> chest</pre></td><td><pre> 상자</pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>DNG.inline.985f<br></td><td><pre> - none here!</pre></td><td><pre> - 여기 없다!</pre></td><td>14 / 17</td><td>9</td></tr>
<tr><td>DNG.inline.988b<br>indent</td><td><pre><br> Thou hast set off a trap!</pre></td><td><pre><br> 함정을 건드렸다!</pre></td><td>27 / 31</td><td>10</td></tr>
<tr><td>DNG.inline.9a0e<br>indent</td><td><pre><br> Attacked by </pre></td><td><pre><br> 공격해 온 적: </pre></td><td>14 / 27</td><td>10</td></tr>
<tr><td>DNG.inline.9a2c<br>indent</td><td><pre>!<br> </pre></td><td><pre>!<br> </pre></td><td>3 / 9</td><td>1</td></tr>
<tr><td>DNG.inline.9a64<br></td><td><pre>Missed!</pre></td><td><pre>빗나갔다!</pre></td><td>8 / 13</td><td>5</td></tr>
<tr><td>DNG.inline.9adc<br></td><td><pre>Hit... </pre></td><td><pre>명중... </pre></td><td>8 / 10</td><td>6</td></tr>
<tr><td>DNG.inline.9af5<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>DNG.inline.9b31<br></td><td><pre>Mental attack!</pre></td><td><pre>정신 공격!</pre></td><td>15 / 14</td><td>6</td></tr>
<tr><td>DNG.inline.9b60<br></td><td><pre>Thief stole a</pre></td><td><pre>도적이 훔친 것:</pre></td><td>14 / 21</td><td>9</td></tr>
<tr><td>DNG.call.9b7e<br></td><td><pre>n</pre></td><td><pre>(생략)</pre></td><td>1 / 0</td><td>4</td></tr>
<tr><td>DNG.inline.9ba3<br></td><td><pre>Armour destroyed!</pre></td><td><pre>갑옷이 파괴됐다!</pre></td><td>18 / 23</td><td>9</td></tr>
<tr><td>DNG.inline.9bc6<br></td><td><pre>A gremlin stole some food!</pre></td><td><pre>그렘린이 식량을 훔쳤다!</pre></td><td>27 / 33</td><td>13</td></tr>
<tr><td>DNG.inline.9cd2<br>indent</td><td><pre><br> Thou dost find </pre></td><td><pre><br> 조사 결과: </pre></td><td>17 / 23</td><td>8</td></tr>
<tr><td>DNG.inline.9cf0<br></td><td><pre>a trapdoor!</pre></td><td><pre>바닥문 발견!</pre></td><td>12 / 17</td><td>7</td></tr>
<tr><td>DNG.inline.9d0b<br></td><td><pre>a secret door!</pre></td><td><pre>비밀문 발견!</pre></td><td>15 / 17</td><td>7</td></tr>
<tr><td>DNG.inline.9d25<br></td><td><pre>nothing.</pre></td><td><pre>아무것도 없다.</pre></td><td>9 / 20</td><td>8</td></tr>
</table>

## SPA

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>SPA.orbit.000<br> Up MI.U1:82d0/9219+0</td><td><pre>Thrust</pre></td><td><pre>추진</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>SPA.orbit.001<br> Down MI.U1:82d0/9219+1</td><td><pre>Retro</pre></td><td><pre>역추진</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>SPA.orbit.002<br> Right MI.U1:82d0/9219+2</td><td><pre>Clockwise</pre></td><td><pre>시계 방향</pre></td><td>9 / 13</td><td>5</td></tr>
<tr><td>SPA.orbit.003<br> Left MI.U1:82d0/9219+3</td><td><pre>Counter-Clockwise</pre></td><td><pre>반시계 방향</pre></td><td>17 / 16</td><td>6</td></tr>
<tr><td>SPA.flight.000<br> Up MI.U1:82d0/93de+0</td><td><pre>Climb</pre></td><td><pre>상승</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>SPA.flight.001<br> Down MI.U1:82d0/93de+1</td><td><pre>Dive</pre></td><td><pre>하강</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>SPA.flight.002<br> Right MI.U1:82d0/93de+2</td><td><pre>Right</pre></td><td><pre>오른쪽</pre></td><td>5 / 9</td><td>3</td></tr>
<tr><td>SPA.flight.003<br> Left MI.U1:82d0/93de+3</td><td><pre>Left</pre></td><td><pre>왼쪽</pre></td><td>4 / 6</td><td>2</td></tr>
<tr><td>SPA.inline.8992<br></td><td><pre>..</pre></td><td><pre>..</pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>SPA.inline.89b3<br>line</td><td><pre>Shld<br>Fuel</pre></td><td><pre>방어막<br>연료</pre></td><td>10 / 21</td><td>3</td></tr>
<tr><td>SPA.inline.8a33<br>indent</td><td><pre><br> Thou hast lifted off!</pre></td><td><pre><br> 이륙했다!</pre></td><td>23 / 21</td><td>6</td></tr>
<tr><td>SPA.inline.8a78<br>indent, indent</td><td><pre><br> No fuel!!<br> Wilt thou drift forever?!?</pre></td><td><pre><br> 연료가 없다!!<br> 영원히 표류할 것인가?!?</pre></td><td>38 / 66</td><td>15</td></tr>
<tr><td>SPA.inline.8b8a<br></td><td><pre>Thy ship melts near the star!</pre></td><td><pre>항성 근처에서 우주선이 녹아 버린다!</pre></td><td>30 / 50</td><td>20</td></tr>
<tr><td>SPA.inline.8bbe<br></td><td><pre>Crunch!</pre></td><td><pre>쾅!</pre></td><td>8 / 4</td><td>2</td></tr>
<tr><td>SPA.inline.8c26<br>indent</td><td><pre><br> Thy shield is drained!</pre></td><td><pre><br> 방어막이 소진됐다!</pre></td><td>24 / 34</td><td>11</td></tr>
<tr><td>SPA.inline.8c4f<br></td><td><pre>Docked! Welcome to Base!</pre></td><td><pre>도킹 완료! 기지에 온 걸 환영하네!</pre></td><td>25 / 46</td><td>20</td></tr>
<tr><td>SPA.inline.8c9a<br>indent, indent, indent</td><td><pre><br> Sorry, but thou canst not<br> refuel thy ship without<br> the 500p Docking Fee. </pre></td><td><pre><br> 미안하지만 도킹료로<br> 500펜스를 내지 않으면<br> 연료를 채워 줄 수 없네. </pre></td><td>74 / 114</td><td>16</td></tr>
<tr><td>SPA.inline.8cf8<br>indent, indent</td><td><pre><br> The spacedoors open, exposing<br> thee to a complete vacuum!</pre></td><td><pre><br> 우주선 문이 열렸다.<br> 완전한 진공에 노출됐다!</pre></td><td>58 / 76</td><td>14</td></tr>
<tr><td>SPA.inline.8da2<br>indent</td><td><pre><br> Choose thy ship: </pre></td><td><pre><br> 우주선을 고르시오: </pre></td><td>19 / 35</td><td>12</td></tr>
<tr><td>SPA.inline.8dea<br>indent</td><td><pre><br> Thou art in the top ship.</pre></td><td><pre><br> 위쪽 우주선에 탔다.</pre></td><td>27 / 35</td><td>12</td></tr>
<tr><td>SPA.inline.8e12<br>indent</td><td><pre><br> Thou art in the bottom ship.</pre></td><td><pre><br> 아래쪽 우주선에 탔다.</pre></td><td>30 / 38</td><td>13</td></tr>
<tr><td>SPA.inline.8e3d<br>indent</td><td><pre><br> Thou art in the right ship.</pre></td><td><pre><br> 오른쪽 우주선에 탔다.</pre></td><td>29 / 38</td><td>13</td></tr>
<tr><td>SPA.inline.8e67<br>indent</td><td><pre><br> Thou art in the left ship.</pre></td><td><pre><br> 왼쪽 우주선에 탔다.</pre></td><td>28 / 35</td><td>12</td></tr>
<tr><td>SPA.inline.8e8b<br>indent</td><td><pre><br> That port is not available.</pre></td><td><pre><br> 그 선착장은 쓸 수 없다.</pre></td><td>29 / 40</td><td>15</td></tr>
<tr><td>SPA.inline.8f53<br>indent</td><td><pre>Only space shuttles are heat<br> shielded for landings!</pre></td><td><pre>착륙할 때 열을 견딜 수 있는 건<br> 왕복선뿐이다!</pre></td><td>52 / 69</td><td>18</td></tr>
<tr><td>SPA.inline.8f8d<br></td><td><pre>Thou hast landed safely! </pre></td><td><pre>무사히 착륙했다! </pre></td><td>26 / 24</td><td>10</td></tr>
<tr><td>SPA.inline.909d<br>indent, indent, line, glyph:0e</td><td><pre><br> HyperJump can only be<br> used in front view mode.<br>◆</pre></td><td><pre><br> 초공간 도약은 전방 시점에서만<br> 쓸 수 있다.<br>◆</pre></td><td>50 / 89</td><td>17</td></tr>
<tr><td>SPA.inline.90e1<br>line</td><td><pre>Sector Scan:<br></pre></td><td><pre>구역 탐색:<br></pre></td><td>14 / 20</td><td>6</td></tr>
<tr><td>SPA.inline.92a0<br>indent, indent, line, glyph:0e</td><td><pre><br> View can&#x27;t be changed<br> whilst in space dock.<br>◆</pre></td><td><pre><br> 우주 선착장에서는<br> 시점을 바꿀 수 없다.<br>◆</pre></td><td>47 / 85</td><td>13</td></tr>
<tr><td>SPA.inline.9374<br></td><td><pre>Speed </pre></td><td><pre>속도 </pre></td><td>7 / 7</td><td>3</td></tr>
<tr><td>SPA.inline.95c2<br></td><td><pre>Center</pre></td><td><pre>중앙</pre></td><td>7 / 6</td><td>2</td></tr>
<tr><td>SPA.inline.96df<br>indent</td><td><pre><br> Hit!!!</pre></td><td><pre><br> 명중!!!</pre></td><td>8 / 17</td><td>6</td></tr>
<tr><td>SPA.inline.9743<br>indent</td><td><pre><br> Thou art still a Space Ace!</pre></td><td><pre><br> 그대는 여전히 우주의 에이스다!</pre></td><td>29 / 51</td><td>18</td></tr>
<tr><td>SPA.inline.9771<br>indent, indent</td><td><pre>Thou hast achieved<br> <br> </pre></td><td><pre>그대에게<br> <br> </pre></td><td>21 / 28</td><td>4</td></tr>
<tr><td>SPA.inline.978d<br>indent, indent</td><td><pre>the rank of<br> <br> </pre></td><td><pre>새로 주어진 칭호는<br> <br> </pre></td><td>14 / 42</td><td>10</td></tr>
<tr><td>SPA.inline.97a2<br></td><td><pre>Space Ace!</pre></td><td><pre>우주의 에이스!</pre></td><td>11 / 20</td><td>8</td></tr>
<tr><td>SPA.inline.97d8<br>indent</td><td><pre><br> Not enough fuel!</pre></td><td><pre><br> 연료가 부족하다!</pre></td><td>18 / 31</td><td>10</td></tr>
<tr><td>SPA.inline.980a<br></td><td><pre>...</pre></td><td><pre>...</pre></td><td>4 / 3</td><td>3</td></tr>
<tr><td>SPA.inline.9831<br></td><td><pre> light speed!</pre></td><td><pre> 광속!</pre></td><td>14 / 8</td><td>4</td></tr>
<tr><td>SPA.inline.989b<br></td><td><pre> complete.</pre></td><td><pre> 완료.</pre></td><td>11 / 8</td><td>4</td></tr>
<tr><td>SPA.inline.99ce<br>indent, indent</td><td><pre><br> Thou must eliminate all<br> enemy craft first.</pre></td><td><pre><br> 먼저 적 함선을 모두<br> 없애야 한다.</pre></td><td>44 / 60</td><td>12</td></tr>
<tr><td>SPA.inline.9ac0<br>line, glyph:0e</td><td><pre>Alien fires!<br>◆</pre></td><td><pre>외계인 발사!<br>◆</pre></td><td>15 / 33</td><td>7</td></tr>
<tr><td>SPA.inline.9aec<br></td><td><pre>You&#x27;ve been hit!</pre></td><td><pre>피격됐다!</pre></td><td>17 / 13</td><td>5</td></tr>
<tr><td>SPA.inline.9b30<br>indent</td><td><pre><br> Thy shield is drained!</pre></td><td><pre><br> 방어막이 소진됐다!</pre></td><td>24 / 34</td><td>11</td></tr>
</table>

## TM

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>TM.inline.8af5<br>line, space:3, line, space:3, line, line, line, space:13, line, line, line, line, space:5, line, space:6, line, line, space:2, line, space:4, line, space:4</td><td><pre><br>   Entering the craft, thou dost<br>   remark upon four holes marked:<br><br><br>             R  G  B  W<br><br> The proper gems fit in each hole.<br><br>     Further examination leads<br>      thee to two discoveries:<br><br>  There is a button marked LAUNCH,<br>    and thou art locked in, with<br>    nothing to do but press it!</pre></td><td><pre><br>   안에 들어서니 구멍 네 개가 보인다.<br>   구멍마다 이런 표시가 있다.<br><br><br>             R  G  B  W<br><br> 알맞은 보석이 각 구멍에 꼭 들어맞는다.<br><br>     더 살펴보니<br>      두 가지 사실을 알 수 있다.<br><br>  발진(LAUNCH)이라 적힌 단추가 있고,<br>    안에 갇혀 버린 그대에게는<br>    그걸 누르는 수밖에 없다는 것!</pre></td><td>270 / 481</td><td>25</td></tr>
<tr><td>TM.inline.8c27<br>line, line, line, line, line, line, line, space:2, line, space:9, line, line, line, space:5, line, space:7</td><td><pre><br><br><br>  As soon as thou hast pressed the<br>large black button, lights begin to<br> dance across the control screens.<br><br>  Generators shake the very floor<br>         beneath thy feet.<br><br> The small craft begins to tremble<br>     and rattle as thy journey<br>       through time begins...</pre></td><td><pre><br><br><br>  커다란 검은 단추를 누르자마자<br>제어판 곳곳에서 불빛이<br> 춤추기 시작한다.<br><br>  발전기가 그대의 발밑에서<br>         바닥을 뒤흔든다.<br><br> 작은 여행선이 덜컹거리며 떨리더니<br>     마침내 그대의 시간 여행이<br>       시작된다...</pre></td><td>253 / 366</td><td>19</td></tr>
<tr><td>TM.inline.8d2c<br>line, line, line, line, line, line, line, line, space:9</td><td><pre><br><br><br><br><br><br> After but a few moments thou dost<br> feel a strong magic pulling thee<br>         from thy craft...</pre></td><td><pre><br><br><br><br><br><br> 얼마 지나지 않아 강력한 마법이<br> 그대를 여행선 밖으로<br>         끌어당긴다...</pre></td><td>95 / 149</td><td>18</td></tr>
<tr><td>TM.inline.8d93<br>line, line, line, line, space:9, line, space:7, line, space:3, line, line, line, line, space:7</td><td><pre><br><br><br><br>         ...A moment later,<br>       thou art face to face<br>   with the evil Mondain himself!<br><br><br><br>       Good luck, this is it!</pre></td><td><pre><br><br><br><br>         ...잠시 후,<br>       그대 앞에 선 자는<br>   바로 사악한 몬데인이다!<br><br><br><br>       행운을 빈다. 이제 결전이다!</pre></td><td>110 / 205</td><td>23</td></tr>
<tr><td>TM.inline.8ee4<br></td><td><pre>with </pre></td><td><pre>무기: </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>TM.inline.8f07<br></td><td><pre>: </pre></td><td><pre>: </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TM.inline.8f19<br></td><td><pre>pass</pre></td><td><pre>대기</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TM.inline.8f73<br>indent</td><td><pre><br> Missed!</pre></td><td><pre><br> 빗나갔다!</pre></td><td>9 / 21</td><td>6</td></tr>
<tr><td>TM.inline.8f80<br>indent</td><td><pre><br> Hit Mondain! </pre></td><td><pre><br> 몬데인 명중! </pre></td><td>15 / 26</td><td>9</td></tr>
<tr><td>TM.inline.8f98<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>TM.inline.9008<br>indent</td><td><pre><br> Mondain is dead!</pre></td><td><pre><br> 몬데인이 죽었다!</pre></td><td>18 / 31</td><td>10</td></tr>
<tr><td>TM.inline.9022<br></td><td><pre> ...or is he?</pre></td><td><pre> ...과연 그럴까?</pre></td><td>14 / 21</td><td>11</td></tr>
<tr><td>TM.inline.9034<br>line, line, line, line, space:5</td><td><pre><br><br><br><br>     THOU ART VICTORIOUS!</pre></td><td><pre><br><br><br><br>     그대가 승리했다!</pre></td><td>27 / 56</td><td>14</td></tr>
<tr><td>TM.inline.917e<br></td><td><pre>North</pre></td><td><pre>북쪽</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>TM.inline.919e<br></td><td><pre>East</pre></td><td><pre>동쪽</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TM.inline.91c0<br></td><td><pre>South</pre></td><td><pre>남쪽</pre></td><td>6 / 6</td><td>2</td></tr>
<tr><td>TM.inline.91e0<br></td><td><pre>West</pre></td><td><pre>서쪽</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TM.inline.9208<br>indent</td><td><pre><br> Thou hast used up that spell!</pre></td><td><pre><br> 그 주문은 다 썼다!</pre></td><td>31 / 33</td><td>12</td></tr>
<tr><td>TM.inline.92a8<br></td><td><pre> failed!</pre></td><td><pre> 실패!</pre></td><td>9 / 8</td><td>4</td></tr>
<tr><td>TM.inline.92b7<br>indent</td><td><pre><br> Not applicable!</pre></td><td><pre><br> 쓸 수 없다!</pre></td><td>17 / 23</td><td>8</td></tr>
<tr><td>TM.inline.92d9<br></td><td><pre>: </pre></td><td><pre>: </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TM.inline.92e4<br></td><td><pre>pass</pre></td><td><pre>대기</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TM.inline.92fd<br>indent</td><td><pre><br> Missed!</pre></td><td><pre><br> 빗나갔다!</pre></td><td>9 / 21</td><td>6</td></tr>
<tr><td>TM.inline.9388<br>indent</td><td><pre><br> Done</pre></td><td><pre><br> 완료</pre></td><td>6 / 14</td><td>3</td></tr>
<tr><td>TM.inline.9392<br></td><td><pre>: </pre></td><td><pre>: </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TM.inline.939d<br></td><td><pre>pass</pre></td><td><pre>대기</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TM.inline.93de<br>indent</td><td><pre><br> Done</pre></td><td><pre><br> 완료</pre></td><td>6 / 14</td><td>3</td></tr>
<tr><td>TM.inline.93e8<br></td><td><pre>: </pre></td><td><pre>: </pre></td><td>3 / 2</td><td>2</td></tr>
<tr><td>TM.inline.93f3<br></td><td><pre>pass</pre></td><td><pre>대기</pre></td><td>5 / 6</td><td>2</td></tr>
<tr><td>TM.inline.942c<br>indent</td><td><pre><br> Done</pre></td><td><pre><br> 완료</pre></td><td>6 / 14</td><td>3</td></tr>
<tr><td>TM.inline.947d<br>indent, indent, indent</td><td><pre><br> &quot;INTERFICIO-NUNC!&quot;<br> The spell doth seem<br> to make him stronger!</pre></td><td><pre><br> &quot;인테르피키오 눈크!&quot;<br> 주문 때문에 오히려 녀석의 힘이<br> 더 세진 듯하다!</pre></td><td>62 / 116</td><td>18</td></tr>
<tr><td>TM.inline.94fe<br></td><td><pre>...&#x27;tis nothing here!?!</pre></td><td><pre>...여긴 아무것도 없는데!?!</pre></td><td>24 / 35</td><td>17</td></tr>
<tr><td>TM.inline.955a<br></td><td><pre>...</pre></td><td><pre>...</pre></td><td>4 / 3</td><td>3</td></tr>
<tr><td>TM.inline.956a<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>TM.inline.9588<br>indent</td><td><pre><br> The Gem is DESTROYED!</pre></td><td><pre><br> 보석이 파괴됐다!</pre></td><td>23 / 31</td><td>10</td></tr>
<tr><td>TM.inline.95b1<br>indent, indent, indent</td><td><pre><br> Mondain&#x27;s magical aura doth<br> seem substantially diminished<br> in the absence of the gem.</pre></td><td><pre><br> 보석이 사라지자<br> 몬데인을 감싸던 마력이<br> 눈에 띄게 약해진 듯하다.</pre></td><td>86 / 112</td><td>15</td></tr>
<tr><td>TM.inline.960b<br>indent, indent</td><td><pre>...it looks<br> as if he is creating the evil<br> gem?!</pre></td><td><pre>...아무래도<br> 저자가 사악한 보석을<br> 만드는 중인 것 같다?!</pre></td><td>48 / 89</td><td>14</td></tr>
<tr><td>TM.inline.963f<br>indent</td><td><pre><br> is not allowed!</pre></td><td><pre><br> 허용되지 않는다!</pre></td><td>17 / 31</td><td>10</td></tr>
<tr><td>TM.inline.965d<br>indent</td><td><pre>...he&#x27;s watching,<br> that would be foolish!</pre></td><td><pre>...저자가 지켜보고 있다.<br> 그건 어리석은 짓이다!</pre></td><td>41 / 71</td><td>15</td></tr>
<tr><td>TM.inline.968a<br>indent</td><td><pre>...Mondain will<br> not negotiate!</pre></td><td><pre>...몬데인은<br> 협상할 생각이 없다!</pre></td><td>31 / 50</td><td>12</td></tr>
<tr><td>TM.inline.971e<br></td><td><pre>Blocked!</pre></td><td><pre>막혔다!</pre></td><td>9 / 10</td><td>4</td></tr>
<tr><td>TM.inline.973b<br>indent</td><td><pre><br> Burned! </pre></td><td><pre><br> 화상! </pre></td><td>10 / 16</td><td>5</td></tr>
<tr><td>TM.inline.9781<br></td><td><pre> points</pre></td><td><pre>점</pre></td><td>8 / 3</td><td>1</td></tr>
<tr><td>TM.inline.9850<br>line, glyph:0e</td><td><pre>You hear a strange chanting<br>◆</pre></td><td><pre>기묘한 주문 소리가 들린다<br>◆</pre></td><td>30 / 52</td><td>14</td></tr>
<tr><td>TM.inline.9976<br>indent</td><td><pre>Attacked by Mondain!<br> </pre></td><td><pre>몬데인이 공격한다!<br> </pre></td><td>22 / 34</td><td>10</td></tr>
<tr><td>TM.inline.99b1<br>line, glyph:0e</td><td><pre>Missed!<br>◆</pre></td><td><pre>빗나갔다!<br>◆</pre></td><td>10 / 29</td><td>5</td></tr>
<tr><td>TM.inline.99e7<br></td><td><pre>Mondain casts </pre></td><td><pre>몬데인의 주문: </pre></td><td>15 / 21</td><td>9</td></tr>
<tr><td>TM.inline.9a15<br>indent</td><td><pre>magic missile!<br> </pre></td><td><pre>마법 화살!<br> </pre></td><td>16 / 22</td><td>6</td></tr>
<tr><td>TM.inline.9a5b<br>indent</td><td><pre>mind blaster!<br> </pre></td><td><pre>정신 파괴!<br> </pre></td><td>15 / 22</td><td>6</td></tr>
<tr><td>TM.inline.9a7e<br>line, glyph:0e</td><td><pre>Hit! Stats are reduced.<br>◆</pre></td><td><pre>명중! 능력치가 떨어진다.<br>◆</pre></td><td>26 / 50</td><td>14</td></tr>
<tr><td>TM.inline.9abf<br>line, glyph:0e</td><td><pre>Missed!<br>◆</pre></td><td><pre>빗나갔다!<br>◆</pre></td><td>10 / 29</td><td>5</td></tr>
<tr><td>TM.inline.9acd<br>indent</td><td><pre>psionic shock!<br> </pre></td><td><pre>초능력 충격!<br> </pre></td><td>16 / 25</td><td>7</td></tr>
<tr><td>TM.inline.9b15<br></td><td><pre>Hit! </pre></td><td><pre>명중! </pre></td><td>6 / 8</td><td>4</td></tr>
<tr><td>TM.inline.9b27<br></td><td><pre> damage</pre></td><td><pre> 피해</pre></td><td>8 / 7</td><td>3</td></tr>
<tr><td>TM.inline.9b61<br>indent</td><td><pre><br> THOU ART DEAD!</pre></td><td><pre><br> 그대는 죽었다!</pre></td><td>16 / 28</td><td>9</td></tr>
<tr><td>TM.inline.9b7f<br>line, line, line, line, line, line</td><td><pre><br><br> Thou hast been defeated by<br>     Mondain the Wizard!<br><br><br>  THE UNIVERSE IS DOOMED!!</pre></td><td><pre><br><br> 그대는 마법사 몬데인에게<br>     패배했다!<br><br><br>  우주는 멸망할 운명이다!!</pre></td><td>84 / 126</td><td>16</td></tr>
<tr><td>TM.restart<br> x=4 y=11</td><td><pre>Press Control-RESET to restart.</pre></td><td><pre>다시 시작하려면 Control-RESET을 누르시오.</pre></td><td>31 / 53</td><td>29</td></tr>
</table>

## NIF

<table>
<tr><th>ID and controls</th><th>English</th><th>한국어</th><th>Bytes<br>EN / UTF-8</th><th>Peak cells</th></tr>
<tr><td>NIF.ending<br> ending 0 [0, 0, 280, 192]</td><td><pre>A rain of silver lightning heralds the death of Mondain. Fleeting glimpses of fates avoided rush through thy mind as the arcane power of the mage’s dying scream echoes in thy ears. A thousand years pass in but a moment’s time as a strange sleep overcomes thee.<br><br>Upon awakening thou dost find thyself in new surroundings. A stately youth in velvet robes helps thee to thy feet whereupon thou dost see the thousands who gaze upon thee in adoration.<br><br>“Thy selfless heroism hath saved our people, my worthy one. Should our gratitude alone not be enough to sustain thee, know that I, Lord British, hereby ordain that the entire realm of Sosaria be at thy service for all time henceforth. So let it be done.”</pre></td><td><pre>은빛 번개가 비처럼 쏟아지며 몬데인의 죽음을 알린다.<br>마법사가 숨을 거두며 내지른 비명에 깃든 마력이<br>귓전에 울린다. 그대가 피한 수많은 운명이<br>머릿속을 스쳐 지나간다.<br>한순간에 천 년이 흐르고<br>그대는 기묘한 잠에 빠져든다.<br><br>눈을 뜨니 낯선 곳이다.<br>벨벳 옷을 입은 위엄 있는 청년이<br>그대를 부축해 일으켜 세운다.<br>눈앞에는 수천 명이 존경에 찬 눈길로<br>그대를 바라보고 있다.<br><br>&quot;용사여, 그대가 몸을 아끼지 않고 용맹을 떨쳐<br>우리 백성을 구했도다.<br>우리의 감사만으로 그대가 살아가기에 부족하다면,<br>나 로드 브리티시가 여기서 명하노니<br>이제부터 영원히 소사리아 온 나라가<br>그대를 섬기리라.<br>그리되게 하라.&quot;</pre></td><td>7680 / 818</td><td>29</td></tr>
</table>
