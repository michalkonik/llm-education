# Kurs: od modelu do własnego agenta — indeks

> **Cel całości.** Po przejściu tego kursu potrafisz **zbudować od zera własnego agenta
> klasy OpenClaw / Claude Code** — pętlę, która czyta pliki, pisze kod, uruchamia polecenia,
> widzi obrazy, słucha i mówi, pamięta kontekst i **działa offline na Twoim sprzęcie** —
> i rozumiesz każdą warstwę pod nią.
>
> Nie „umiesz użyć frameworka". Rozumiesz, dlaczego framework robi to, co robi, i umiesz to
> napisać sam. **Dopiero potem świadomie wybierasz gotowe narzędzia.**

---

## Droga

```
  CZĘŚĆ 1 ──► rozmawiasz z modelem, rozumiesz stos
     │        tokeny/wagi/runtime/serwer, llama-cli, llama-server, curl
     ▼
  CZĘŚĆ 2 ──► CZUJESZ model
     │        tokenizer, logity, próbkowanie, KV-cache, embeddingi
     ▼
  CZĘŚĆ 3 ──► ZMUSZASZ model do posłuszeństwa
     │        szablon czatu, gramatyki GBNF, determinizm, ewaluacja
     ▼
  CZĘŚĆ 4 ──► dajesz modelowi PAMIĘĆ
     │        embeddingi, baza wektorowa, chunking, cytowania, kompakcja
     ▼
  CZĘŚĆ 5 ──► dajesz mu ZMYSŁY
     │        wizja, Whisper (słuch), Piper (mowa) — plus lista sprzętu
     ▼
  CZĘŚĆ 6 ──► budujesz PĘTLĘ AGENTA          ◄── tu powstaje „Twój OpenClaw"
     │        narzędzia, edycja plików, shell, błędy, subagenci, dziennik
     ▼
  CZĘŚĆ 7 ──► zamykasz go w KLATCE
     │        bwrap, limity, sieć, prompt injection, audyt, monitoring
     ▼
  CZĘŚĆ 8 ──► robisz to SZYBKO
     │        prompt cache, dekodowanie spekulatywne, kwantyzacja, LoRA, multi-GPU
     ▼
  CZĘŚĆ 9 ──► POZNAJESZ EKOSYSTEM
     │        alternatywne silniki, OCR, bazy, frameworki — CUDA, ROCm i Apple Silicon
     ▼
  CZĘŚĆ 10 ─► opcjonalnie: HYBRYDA z Claude API
              routing, granica prywatności, offline-first
```

⚠️ **Kolejność nie jest dekoracją.** Część 6 nie da się zrozumieć bez części 3 (bez
gramatyk lokalny model nie wywoła narzędzia niezawodnie). Część 8 nie da się zrozumieć bez
części 2 (bez KV-cache nie wiesz, co optymalizujesz). **Nie przeskakuj — poza częścią 9,
którą możesz czytać kiedykolwiek.**

---

> **Wymagania wstępne i progi sprzętowe**
>
> - **Umiejętności:** swoboda w terminalu (Linux lub macOS), podstawy Pythona 3 i `curl`. Wiedza z uczenia maszynowego nie jest wymagana.
> - **Minimum:** 8–12 GB VRAM (NVIDIA CUDA / AMD ROCm) lub 16 GB pamięci zunifikowanej (Apple Silicon), ewentualnie samo CPU z 16+ GB RAM — uruchamia modele 4B–8B Q4 płynnie we wszystkich podstawowych ćwiczeniach.
> - **Zalecane:** 16–24 GB VRAM (lub 24–32 GB Apple Silicon) — komfortowa praca z modelami 11B–20B, większym oknem kontekstu i szybszą pętlą agenta.
> - **Multi-GPU (opcjonalnie):** 2+ karty GPU odblokowują modele 32B–80B, zapas VRAM na dekodowanie spekulatywne i sekcję skalowania multi-GPU w części 8.

---

## Pliki

| # | Plik | Poziom | Czego się nauczysz | Czas |
| :-- | :-- | :-- | :-- | :-- |
| 1 | [PODSTAWY-LOKALNYCH-MODELI.md](PODSTAWY-LOKALNYCH-MODELI.md) | ⭐ | stos lokalnego LLM, kwantyzacja GGUF, pobieranie modeli, `llama-cli`, `llama-server`, `llama-swap`, pierwsze narzędzia | ~3 h |
| 2 | [02-WNETRZE-MODELU.md](02-WNETRZE-MODELU.md) | ⭐⭐ | tokenizer, logity, **próbkowanie**, **KV-cache**, embeddingi, perplexity | ~4 h |
| 3 | [03-KONTROLA-I-NIEZAWODNOSC.md](03-KONTROLA-I-NIEZAWODNOSC.md) | ⭐⭐⭐ | surowy szablon czatu, ⭐ **gramatyki GBNF**, JSON Schema, determinizm, **harness ewaluacyjny** | ~5 h |
| 4 | [04-PAMIEC-RAG-I-KONTEKST.md](04-PAMIEC-RAG-I-KONTEKST.md) | ⭐⭐⭐⭐ | embeddingi, **baza wektorowa od zera**, chunking, BM25, hybryda, cytowania, kompakcja | ~6 h |
| 5 | [05-MULTIMODALNOSC.md](05-MULTIMODALNOSC.md) | ⭐⭐⭐⭐ | **wizja** (`llama-mtmd`), **Whisper**, **Piper**, pętla głosowa + ⭐ **przewodnik sprzętowy** | ~6 h |
| 6 | [06-PETLA-AGENTA-OD-ZERA.md](06-PETLA-AGENTA-OD-ZERA.md) | ⭐⭐⭐⭐ | ⭐⭐ **pętla agenta**, protokół narzędzi, `read`/`edit`/`bash`, strażnik, subagenci, dziennik | ~8 h |
| 7 | [07-SANDBOX-BEZPIECZENSTWO-MONITORING.md](07-SANDBOX-BEZPIECZENSTWO-MONITORING.md) | ⭐⭐⭐⭐ | `bwrap`, `systemd-run`, kontrola sieci, ⭐ **prompt injection**, audyt, monitoring | ~5 h |
| 8 | [08-OPTYMALIZACJA-OFFLINE.md](08-OPTYMALIZACJA-OFFLINE.md) | ⭐⭐⭐⭐⭐ | prompt cache, ⭐ **dekodowanie spekulatywne**, routing, własna kwantyzacja, LoRA, skalowanie multi-GPU | ~7 h |
| 9 | [09-KRAJOBRAZ-NARZEDZI.md](09-KRAJOBRAZ-NARZEDZI.md) | ⭐⭐⭐ | ⭐ **katalog narzędzi** (zgodność z CUDA, ROCm i Apple Silicon): silniki, OCR, bazy, frameworki, ewaluacja | ~3 h |
| 10 | [10-HYBRYDA-LOKALNY-PLUS-CLAUDE.md](10-HYBRYDA-LOKALNY-PLUS-CLAUDE.md) | ⭐⭐⭐ | granica prywatności, router hybrydowy, koszty, **offline-first** | ~3 h |

**Łącznie: ~50 godzin pracy z klawiaturą.** To nie jest kurs do przeczytania.

---

## Konwencje we wszystkich plikach

Załaduj zmienne środowiskowe kursu raz na sesję terminala, aby każde polecenie znalazło binarki `llama.cpp` (`$LB`) oraz Twoje modele (`$M`):

```bash
cd ~/llm-education   # katalog repozytorium (u Ciebie może być inny)
source rig-env.sh
```

Edytuj `rig-env.sh` w katalogu głównym repozytorium (zmienne są na górze pliku): ścieżki do Twoich modeli
(`$M`, `$BIELIK`, …), do `llama.cpp` (`$LB`) oraz opcjonalnie widoczność GPU (`CUDA_VISIBLE_DEVICES` na NVIDIA
lub `HIP_VISIBLE_DEVICES` na AMD ROCm). Każdą zmienną możesz też ustawić w powłoce przed `source rig-env.sh` —
skrypt uzupełnia tylko wartości domyślne. Następnie sprawdź:

```bash
source $LLMEDU/rig-env.sh
$LB/llama-cli --version    # wypisuje wersję i numer kompilacji llama.cpp
```

### Modele referencyjne używane w przykładach

| Skrót | Typowy rozmiar | Rola w kursie |
| :-- | --: | :-- |
| `$BIELIK` | ~11,9 GB | model polskojęzyczny Q8 — ćwiczenia w języku polskim |
| `$OSS20` | ~12,1 GB | ⭐ **główny model agenta** — szybkie rozumowanie i narzędzia |
| `$QWEN32` | ~19,8 GB | silniejszy model gęsty — większy poziom w routerze |
| `$QWEN80` | ~49,7 GB | model MoE — eksperymenty z `-cmoe` i odciążaniem na wiele GPU / RAM |
| `$DRAFT` | ~850 MB | ⭐ **model szkicowy** — dekodowanie spekulatywne (część 8) |

> **Lżejsze modele na 8–16 GB VRAM lub Apple Silicon:** `$BIELIK` służy przede wszystkim do
> ćwiczeń po polsku, a żaden z powyższych modeli nie jest obowiązkowy. **Dowolny model Instruct
> 7B–14B w formacie GGUF** (np. `Qwen2.5-7B-Instruct` lub `Llama-3.1-8B-Instruct` w `Q4_K_M`,
> ~4,5–5 GB) zadziała jako lżejszy zamiennik — wystarczy wskazać pobrane pliki `.gguf` w `rig-env.sh`.

---

## Zasady tego kursu

1. **Żadnych frameworków, dopóki nie napiszesz tego sam.** Framework poznasz w części 9
   i będziesz wiedział, co ukrywa.
2. **Czysty Python, bez `numpy` i bez `torch`.** Iloczyn skalarny napisany pętlą uczy
   więcej niż `np.dot()`. Tam, gdzie potrzebna jest zewnętrzna biblioteka, jest to powiedziane wprost.
3. **Każde polecenie ma wytłumaczone, co robi i jakiego wyjścia oczekiwać.**
4. **Każdy rozdział kończy się ćwiczeniem, które coś realnie produkuje.**
5. **Nie optymalizuj bez pomiaru.** Każda dźwignia w części 8 ma liczbę przed i po.
6. **Pułapki (`P…`) mają wspólną numerację.** P1–P18 to ogólne pułapki konfiguracji GPU i sprzętu (istotne
   z nich są objaśnione tam, gdzie występują). **Pułapki programowe z tego kursu: P20–P52.**

---

## Rejestr pułapek programowych

| ID | Pułapka | Część |
| :-- | :-- | :-- |
| P20 | Liczenie tokenów tokenizerem innego modelu | 2 |
| P21 | `repeat_penalty > 1.0` psuje generowanie JSON | 2 |
| P22 | Kontekst to VRAM: wagi + KV-cache razem | 2 |
| P23 | Przepełnienie kontekstu bywa **ciche** | 2 |
| P24 | Model generatywny jako embeddingowy — słaby | 2 |
| P25 | Nie każdy model ma rolę `system` | 3 |
| P26 | Gramatyka bez wyjścia zapętla generowanie | 3 |
| P27 | Gramatyka kosztuje 10–30 % tok/s | 3 |
| P28 | Jeden profil próbkowania dla całego agenta | 3 |
| P29 | Fragment bez metadanych — słabo znajdowany | 4 |
| P30 | Wektory bezużyteczne dla identyfikatorów | 4 |
| P31 | Kompakcja gubi dokładne liczby | 4 |
| P32 | Zintegrowane GPU (iGPU) wykryte przez ROCm — modele lądują na małym VRAM | 5 |
| P33 | `mmproj` niezgodny z modelem | 5 |
| P34 | OuteTTS słabo mówi po polsku | 5 |
| P35 | TTS bez normalizacji liczb | 5 |
| P36 | Whisper halucynuje na ciszy i szumie | 5 |
| P37 | Model zapomina wywołać `odpowiedz` | 6 |
| P38 | Brak kontroli świeżości — agent zjada zmiany człowieka | 6 |
| P39 | Biała lista poleceń **nie jest** piaskownicą | 6 |
| P40 | Jedna obserwacja wypełnia całe okno kontekstu | 6 |
| P41 | Delegacja ma koszt stały | 6 |
| P42 | `--bind` zamiast `--ro-bind` na katalogu systemowym | 7 |
| P43 | Podłączenie katalogu domowego kończy piaskownicę | 7 |
| P44 | Brak `--new-session` — wstrzykiwanie do terminala | 7 |
| P45 | `HTTP_PROXY` to konwencja, nie wymuszenie | 7 |
| P46 | Zmienny prompt systemowy zabija prompt cache | 8 |
| P47 | Model szkicowy zjada VRAM i może zwolnić | 8 |
| P48 | Routing między serwerami unieważnia cache | 8 |
| P49 | PPL na tekście kalibracyjnym jest sztucznie dobre | 8 |
| P50 | `-np` dzieli kontekst, nie mnoży wydajności | 8 |
| P51 | Filtr regexowy przepuści nieprzewidziane | 10 |
| P52 | Ciche uzależnienie od chmury | 10 |

---

## Gdzie co leży

| Plik | Rola |
| :-- | :-- |
| **kurs `00`–`10`** | **jak to działa i jak zbudować na tym agenta** |
| `rig-env.sh` (katalog główny repo) | ścieżki do modeli i binarek, opcjonalny wybór GPU |

**Katalogi, które powstaną w trakcie kursu:**

```
$KURS/       narzędzia pomiarowe, RAG, zestawy ewaluacyjne
$AGENT/      ⭐ Twoja pętla agenta, piaskownica, audyt, dzienniki
$NARZEDZIA/whisper.cpp/  STT (część 5)
$NARZEDZIA/piper/      TTS (część 5)
~/models/     modele: embed/, vl/, tts/, wlasne/
```

---

## Zanim zaczniesz — sprawdź stanowisko

```bash
# 1. Sprawdź GPU / pamięć zunifikowaną (uruchom wariant dla swojego sprzętu):
nvidia-smi                                                  # NVIDIA (CUDA)
rocm-smi --showid                                           # AMD (ROCm)
system_profiler SPDisplaysDataType | grep -E "Chipset|VRAM|Metal"  # Apple Silicon (macOS)

# 2. Sprawdź binarki llama.cpp (zainstalujesz je w części 1, jeśli jeszcze ich nie masz):
source $LLMEDU/rig-env.sh && $LB/llama-cli --version

# 3. Sprawdź pobrane modele GGUF (na start wystarczy jeden model Instruct 7B+):
find ~/models -name '*.gguf' 2>/dev/null

# 4. Sprawdź wolne miejsce na dysku (zaplanuj 20–50+ GB zależnie od liczby modeli):
df -h ~ | tail -1
```

> **Uwaga dla AMD ROCm (Pułapka P12/P32) — zintegrowane GPU (iGPU) widoczne jako urządzenie ROCm.**
> W komputerach stacjonarnych ze zintegrowaną grafiką obok dedykowanych kart AMD narzędzie `rocm-smi`
> może pokazać iGPU (często z zaledwie 512 MB–2 GB VRAM) jako dodatkowe urządzenie ROCm. Małe modele
> potrafią tam wylądować i działać 50× wolniej. Ustaw `HIP_VISIBLE_DEVICES` w `rig-env.sh` (np.
> `HIP_VISIBLE_DEVICES=0` lub `0,1` po sprawdzeniu `rocm-smi --showid` / `amd-smi list`), aby
> `llama.cpp` korzystało wyłącznie z dedykowanych kart GPU. Po dołożeniu lub przełożeniu kart sprawdź
> indeksy ponownie i zaktualizuj `rig-env.sh`.

---

**Start: [PODSTAWY-LOKALNYCH-MODELI.md](PODSTAWY-LOKALNYCH-MODELI.md).**

---

## Po tym kursie: kurs 2

**[`../kurs_aplikacje_agentowe/00-INDEKS.md`](../kurs_aplikacje_agentowe/00-INDEKS.md)** — ⭐ **aplikacje agentowe na modelach lokalnych.**
Dziewiętnaście części, ~102 h. Kurs 1 uczy, **jak działa model**. Kurs 2 uczy,
**jak zbudować wokół niego system, któremu można zaufać**:

```
harness na wiele okien kontekstu · pamięć bi-temporalna · code-mode
piaskownica produkcyjna · proaktywność · flota trzech agentów
ewaluacja i ślady · OWASP ASI01–ASI10 · wydania i runbook
```

Buduje **jeden rosnący system** `$OSA/` z trzema agentami osobistymi.
Każda część ma **eksperyment z pustą tabelą na Twój pomiar**. Pułapki **P60–P139**.

⚠️ **Nie zaczynaj kursu 2 przed częścią 6 kursu 1** — cały kurs 2 stoi na pętli
agenta, którą tam budujesz.
