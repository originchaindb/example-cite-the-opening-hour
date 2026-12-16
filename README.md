# Cite the opening hour

**Observatory tours** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3601) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#cite-the-opening-hour)

**When does the telescope tour start?** A visitor asks a simple question. Retrieval augmented generation gives a language model the relevant note before it writes an answer, so the visitor can check the source.

Think of an open book quiz. Find the right page first. The project retrieves a matching note and asks a local model to read it.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-cite-the-opening-hour.git
cd example-cite-the-opening-hour
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | topic | body |
| --- | --- | --- |
| A | telescope | telescope tour starts at nine |
| B | garden | garden tour starts at six |
| C | gallery | gallery opens at ten |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.visits` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, topic
FROM unishop.visits
ORDER BY id;
```

Look at the topics. The garden and telescope tours start at different times, so the word tour alone won't help.

### 2. Answer the question

```sql
SELECT id, body
FROM unishop.visits
WHERE topic = 'telescope';
```

Keep the telescope note and its label. Page A says nine. Compare the generated draft with those exact words.

```json
[
  {
    "id": "A",
    "body": "telescope tour starts at nine"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Inspect how this project handles evidence before presenting an answer. The demonstration uses only the records in your practice table.

Install local inference with `python -m pip install -r model-requirements.txt`. On first use, the project downloads pinned public ONNX weights from Hugging Face. Computation runs locally on the CPU without a model API key. The sample database receives the records and, for image search, the derived vectors. Treat generated language as a draft and compare it to the original source. See the [CLIP model](https://huggingface.co/Xenova/clip-vit-base-patch32) and [FLAN-T5 model](https://huggingface.co/Xenova/flan-t5-small) for model details.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Ask for the garden time next. Make sure the citation changes with the answer.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
