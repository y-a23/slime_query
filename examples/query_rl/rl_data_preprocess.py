from datasets import load_dataset

# Load the original dataset
ds = load_dataset("/nfsdata3/yiao/data/PaperSearchQA/", split="test")
import pdb; pdb.set_trace()


# Map to extract the ground_truth from the reward_model dict and create a new 'label' field
def transform(example):
    return {
        "question": example["question"],
        "final_answer": example['golden_answers'],
        "metadata": {
            "pmid": example["pmid"],
            'paper_title': example['paper_title'],
            'question_original': example['question_original'],
            'answer': example['answer'],
            'cat_num': example['cat_num'],
        }
    }


ds2 = ds.map(transform, remove_columns=ds.column_names)

# Optionally, verify the first few entries
print(ds2[0])

# save to jsonl
ds2.to_json("/nfsdata3/yiao/data/PaperSearchQA_slime/PaperSearchQA_test.jsonl", orient="records", lines=True)
