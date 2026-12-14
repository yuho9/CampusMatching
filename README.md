# CampusMatching

대학생이 프로젝트를 찾고 팀원을 모집한 뒤, 같은 서비스에서 일정과 미션을 관리하는 웹 애플리케이션입니다. 대학 팀 프로젝트의 공동 개발 결과물을 바탕으로 화면 구성을 개선한 개인 포트폴리오입니다.

[홈 화면 비교](#홈-화면-비교) · [화면 둘러보기](#화면-둘러보기) · [실행 방법](#실행-방법) · [검증과 한계](#검증과-한계)

![추천 프로젝트와 팀원을 한 화면에서 볼 수 있는 홈](docs/screenshots/after/desktop-home.png)

## 개발 배경과 역할

팀 프로젝트를 시작할 때 모집 글에서는 역할과 기술을 확인하고, 지원자의 작업물은 다른 채널에서 받아 보는 경우가 많습니다. 팀이 만들어지면 각자의 공강을 맞추고 누가 어떤 일을 맡았는지 다시 정리해야 합니다. CampusMatching은 이 과정을 **탐색 → 지원·제안 → 매칭 → 협업**으로 연결합니다.

| 구분 | 기여 범위 |
| --- | --- |
| [기존 대학 팀 프로젝트](https://github.com/yuho9/0103DBP) | 팀장으로서 프로젝트 진행을 조율하고 DB 설계와 웹 개발을 담당했습니다. 서비스와 백엔드는 팀원들과 공동으로 개발했습니다. |
| 개인 리뉴얼 | 기준 커밋 `3c6395f`에서 출발해 23개 화면과 공통 컴포넌트를 정리했습니다. 탐색 카드와 프로필의 정보 배치, 반응형 레이아웃, 키보드 포커스를 개선하고 홈의 Oracle CLOB 출력 오류를 수정했습니다. |

## 주요 기능

| 사용자 흐름 | 할 수 있는 일 |
| --- | --- |
| 프로젝트 찾기 | 키워드, 카테고리, 모집 조건으로 탐색하고 관심 프로젝트를 스크랩하거나 포트폴리오와 함께 지원합니다. |
| 팀원 찾기 | 희망 역할과 기술을 확인하고 공개 대표 포트폴리오를 읽은 뒤 팀원 제안을 보냅니다. |
| 내 활동 관리 | 프로필과 포트폴리오를 편집하고 대표 여부, 공개 범위, PDF 첨부파일, 업적을 관리합니다. |
| 매칭 관리 | 팀장은 지원자와 보낸 제안을, 팀원은 지원 내역과 받은 제안을 확인합니다. 상태와 권한에 따라 수락·거절 등의 동작이 표시됩니다. |
| 협업 | 대시보드에서 팀원별 진행률을 보고, 팀 미션 배정·승인과 개인 할 일을 관리합니다. 주간 시간표에서 서로 가능한 시간을 비교합니다. |

### 업적 기반 홈 추천

로그인 사용자의 포트폴리오와 프로젝트에서 관심 키워드를 구합니다. 프로젝트 추천에는 프로젝트 소유자의 업적을, 팀원 추천에는 해당 팀원의 업적을 반영합니다.

- 키워드 점수는 후보와 일치한 고유 키워드 수에 5를 곱합니다.
- 업적 점수는 프로젝트 성공 횟수 × 3, 미션 완료 횟수 × 2, 받은 스크랩 수를 더한 뒤 최대 10점으로 제한합니다.
- 두 점수의 합을 기준으로 정렬하고 프로젝트와 팀원을 각각 최대 3개까지 표시합니다. 정렬 전에 후보를 섞기 때문에 동점 순서는 달라질 수 있습니다.

[추천 DAO](src/main/java/com/campusmatching/model/dao/HomeRecommendationDAO.java) · [조회 매퍼](src/main/resources/com/campusmatching/model/mapper/HomeRecommendationMapper.xml) · [홈 컨트롤러](src/main/java/com/campusmatching/controller/HomeController.java)

### Oracle CLOB 출력 오류 수정

MyBatis가 프로젝트 설명을 `Map<String, Object>`에 담을 때 Oracle CLOB 객체가 그대로 전달됐습니다. JSP에서 객체를 출력하면 설명 대신 객체 식별 문자열이 보였습니다. 추천 순위와 개수를 결정한 뒤 JDBC 세션이 열려 있는 동안 선택된 설명의 `java.sql.Clob`만 문자열로 읽도록 수정했습니다. 기존 문자열과 null은 유지합니다. 조회 조건, 가중치, 정렬 과정과 스키마는 변경하지 않았습니다.

## 홈 화면 비교

같은 검증용 프로젝트와 팀원 데이터를 사용해 기존 화면과 리뉴얼 화면을 브라우저에서 렌더링했습니다. 아래 이미지를 선택하면 원본 크기로 볼 수 있습니다.

| 기존 팀 프로젝트 · `3c6395f` | 개인 리뉴얼 · Cotton & Felt |
| --- | --- |
| ![기존 홈](docs/screenshots/before/desktop-home.png) | ![리뉴얼 홈](docs/screenshots/after/desktop-home.png) |

모집 상태와 마감일을 빨리 비교할 수 있도록 티켓 상단에 분류와 상태를, 절취선 아래에 인원과 마감 정보를 배치했습니다. 프로필은 학생증처럼 구성하고 매칭 메시지에는 편지, 작업 공간에는 다이어리의 시각 요소를 사용했습니다. 버건디와 밝은 배경, 목화 로고, 로컬 폰트를 공통으로 사용했습니다.

## 화면 둘러보기

**모든 캡처는 실제 JSP와 가상의 검증 데이터로 구성했습니다.** 실제 학생이나 개인 포트폴리오의 정보는 사용하지 않았습니다. 캡처용 데이터와 임시 JSP는 배포본에 포함되지 않습니다.

| 프로젝트 탐색 | 프로젝트 상세 |
| --- | --- |
| ![필터와 티켓 카드](docs/screenshots/after/desktop-projects.png) | ![모집 정보와 지원 동선](docs/screenshots/after/desktop-project-detail.png) |
| **팀원 탐색** | **공개 포트폴리오** |
| ![팀원 프로필 카드](docs/screenshots/after/desktop-members.png) | ![포트폴리오 상세](docs/screenshots/after/desktop-portfolio.png) |
| **마이페이지와 업적** | **매칭 관리** |
| ![프로필과 업적 배지](docs/screenshots/after/desktop-mypage.png) | ![받은 지원과 처리 상태](docs/screenshots/after/desktop-matching.png) |
| **프로젝트 대시보드** | **When to Meet** |
| ![팀원별 진행률](docs/screenshots/after/desktop-dashboard.png) | ![주간 공통 가능 시간](docs/screenshots/after/desktop-schedule.png) |
| **To Do List와 팀 미션** | **로그인** |
| ![개인 할 일과 미션 승인](docs/screenshots/after/desktop-missions.png) | ![로그인](docs/screenshots/after/desktop-login.png) |

[회원가입 화면 보기](docs/screenshots/after/desktop-register.png)

### 모바일 화면

기본 콘텐츠 폭은 92%, 최대 폭은 1120px입니다. 좁은 화면에서는 탐색 카드를 한 열로 정리하고 작업 공간 메뉴를 상단에 배치했습니다. 주간 시간표는 표 안에서 가로로 이동할 수 있습니다. 탐색 목록은 조회된 순서대로 6개씩 표시하며 전체 보기로 전환할 수 있습니다.

| 홈 | 프로젝트 탐색 | 마이페이지 | 작업 공간 |
| --- | --- | --- | --- |
| ![모바일 홈](docs/screenshots/after/mobile-home.png) | ![모바일 탐색](docs/screenshots/after/mobile-projects.png) | ![모바일 프로필](docs/screenshots/after/mobile-mypage.png) | ![모바일 대시보드](docs/screenshots/after/mobile-dashboard.png) |

## 기술 스택과 시스템 구조

- **화면** — JSP 4, JSTL 3, HTML, CSS, JavaScript
- **서버** — Java 21, Jakarta Servlet 6.1, Apache Tomcat 11
- **데이터** — Oracle, JDBC, MyBatis 3.5, Apache Commons DBCP 2
- **빌드** — Maven, WAR 패키징

```text
브라우저
  → DispatcherServlet → RequestMapping → Controller
                                         ├─ Service / DAO → JDBC 또는 MyBatis → Oracle
                                         └─ JSP / JSTL → HTML 응답
```

[컨트롤러](src/main/java/com/campusmatching/controller) · [데이터 접근 계층](src/main/java/com/campusmatching/model/dao) · [화면](src/main/webapp/pages) · [디자인 시스템](src/main/webapp/assets/cotton)

## 실행 방법

Java 21, Maven, Tomcat 11 및 애플리케이션과 호환되는 Oracle 스키마가 필요합니다. 이 저장소에는 운영 DB 덤프나 접속 정보가 포함되지 않습니다. 데이터가 필요한 화면을 실행하려면 사용 권한이 있는 별도 DB를 준비해야 합니다.

1. Tomcat 프로세스에서 아래 환경변수를 읽을 수 있도록 설정합니다. 실제 값은 저장소에 기록하지 않습니다.

   | 환경변수 | 용도 |
   | --- | --- |
   | `CAMPUS_DB_URL` | Oracle JDBC 접속 URL |
   | `CAMPUS_DB_USER` | DB 사용자 |
   | `CAMPUS_DB_PASSWORD` | DB 비밀번호 |
   | `CAMPUS_UPLOAD_DIR` | 선택 사항. 프로필 사진과 PDF를 저장할 쓰기 가능한 경로 |

2. 저장소 루트에서 빌드합니다.

   ```sh
   mvn clean package
   ```

3. `target/0103DBP.war`를 전용 Tomcat의 `webapps/CampusMatching.war`로 배치하고 서버를 시작합니다. 기존 배포본이 있다면 먼저 백업합니다.
4. HTTP 포트를 8081로 설정한 환경에서 [로컬 사이트](http://localhost:8081/CampusMatching/)를 엽니다. 이 주소는 개발 PC에서만 사용하는 실행 예시입니다.

## 검증과 한계

| 항목 | 확인 범위 |
| --- | --- |
| 빌드 및 실행 | Maven WAR 빌드, Tomcat JSP 26개 컴파일, 최종 배포 후 홈·프로젝트·팀원·로그인·회원가입의 HTTP 200 응답 |
| 브라우저 | Chrome 1440px 및 390px에서 각 26개 화면 상태의 레이아웃, 이미지, 헤더·푸터, 키보드 포커스와 JavaScript 예외 확인 |
| Oracle 읽기 | 추천 프로젝트 설명 3건을 JDBC로 읽은 원문과 비교해 일치 확인. 일반 문자열, null, 빈 CLOB, 긴 한글 CLOB은 별도 검증 |
| 권한별 표시 | 임시 세션과 검증용 데이터로 팀장·팀원 버튼 표시와 모달 확인 |
| 미검증 | 실제 계정 인증, DB 쓰기와 상태 전환, 실제 파일 업로드·다운로드, 실기기 및 Safari 동작 |

저장소에 Maven 자동 테스트가 없어 빌드 시 단위 테스트는 실행되지 않았습니다. 화면 검증만으로 실제 권한 처리와 데이터 저장까지 보장할 수 없습니다.

## 공동 기여와 에셋

- 기존 팀 프로젝트의 기여 기록을 유지했습니다. 공동 코드와 에셋의 외부 공개·재배포 범위는 원 기여자 및 권리자와 확인해야 합니다.
- Work를 디자인 제작에, Codex를 UI 구현과 검증 및 CLOB 출력 오류 수정에 활용했습니다.
- [Pretendard Variable](src/main/webapp/assets/cotton/Pretendard-LICENSE.txt)과 [Bree Serif](src/main/webapp/assets/cotton/Bree-LICENSE.txt)는 각각 SIL Open Font License 1.1에 따라 사용하며 라이선스 파일을 함께 보관합니다.
- 목화 로고와 펠트 일러스트는 제공된 디자인 자료를 사용했습니다. 공식 솜솜이 원화는 확보하지 않았으며 기본 프로필에는 사용자별 대체 이미지를 사용합니다.
