@extends('layouts.app')

@section('content')
<style>
    .kyc-create-wrapper {
        max-width: 1200px;
    margin: 0 auto;
    padding: 24px 0;
}


   .kyc-create-wrapper h1 {
        font-size: 26px;
        font-weight: 700;
        margin-bottom: 20px;
        color: #1f2937;
    }

    /* Card */
    .kyc-create-wrapper .card {
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 4px 14px rgba(0,0,0,0.06);
        padding: 20px;
        margin-bottom: 24px;
        border: 1px solid #eef2f7;
    }
   .kyc-create-wrapper .card h3 {
        font-size: 18px;
        font-weight: 600;
        margin-bottom: 16px;
        border-bottom: 1px solid #f1f5f9;
        padding-bottom: 6px;
        color: #374151;
    }

    /* Labels + Inputs */
  .kyc-create-wrapper  label {
        font-size: 14px;
        font-weight: 500;
        color: #374151;
        display: block;
        margin-bottom: 6px;
    }
   .kyc-create-wrapper input[type="text"] {
        width: 100%;
        padding: 10px 12px;
        border: 1px solid #d1d5db;
        border-radius: 8px;
        font-size: 14px;
        transition: border-color .2s, box-shadow .2s;
    }
   .kyc-create-wrapper input[type="text"]:focus {
        outline: none;
        border-color: #2563eb;
        box-shadow: 0 0 0 3px rgba(37,99,235,.2);
    }
.kyc-input-handler input {
    width: 100%;
}
    /* Grid */
    .kyc-create-wrapper .grid {
        display: grid;
        gap: 16px;
    }
    .kyc-create-wrapper .grid-2 {
        grid-template-columns: repeat(auto-fit,minmax(250px,1fr));
    }

    /* Buttons */
   .kyc-create-wrapper .btn {
        background: #f3f4f6;
        border: 1px solid #d1d5db;
        border-radius: 8px;
        padding: 8px 14px;
        font-size: 14px;
        cursor: pointer;
        transition: all .2s;
    }
   .kyc-create-wrapper .btn:hover {
        background: #e5e7eb;
    }
   .kyc-create-wrapper .btn-danger {
        background: #fee2e2;
        border: 1px solid #fca5a5;
        color: #b91c1c;
    }
  .kyc-create-wrapper  .btn-danger:hover {
        background: #fecaca;
    }
  .kyc-create-wrapper  .btn-primary {
        background: #2563eb;
        color: #fff;
        border: none;
        padding: 10px 18px;
        font-weight: 600;
    }
   .kyc-create-wrapper .btn-primary:hover {
        background: #1d4ed8;
    }

    /* Field block */
   .kyc-create-wrapper .field-block {
        background: #f9fafb;
        border: 1px solid #e5e7eb;
        border-radius: 10px;
        padding: 16px;
        margin-bottom: 12px;
    }

</style>

<div class="kyc-create-wrapper">
    <h1>Generate KYC Link</h1>

    <form method="POST" action="{{ route('admin.kyc_forms.store') }}">
        @csrf

        <div class="card">
            <label>Form Title</label>
            <input type="text" name="title" required placeholder="Enter form title">
        </div>

        <div class="card">
            <h3>Fields</h3>
            <div id="fields"></div>
            <button type="button" id="addField" class="btn">+ Add Field</button>
        </div>

        <input type="hidden" name="fields_json" id="fields_json">

        <button class="btn btn-primary" onclick="beforeSubmit(event)">
            Create Unique KYC Link
        </button>
    </form>
</div>

<script>
const fields = [];
const fieldsDiv = document.getElementById('fields');

document.getElementById('addField').addEventListener('click', () => {
    const idx = fields.length;
    const key = `field_${idx+1}`;
    fields.push({ key, label: '', required: true });
    render();
});

function render() {
    fieldsDiv.innerHTML = '';
    fields.forEach((f,i)=>{
        const wrap = document.createElement('div');
        wrap.className='field-block';
        wrap.innerHTML = `
            <div class="grid grid-2 kyc-input-handler">
                <div>
                    <label>Title/Label</label>
                    <input required value="${f.label}" 
                        oninput="fields[${i}].label=this.value" 
                        placeholder="e.g. Enter Your Title">
                </div>
                <div>
                    <label>Key</label>
                    <input required value="${f.key}" 
                        oninput="fields[${i}].key=this.value">
                </div>
            </div>
            <div style="margin-top:10px;display:flex;justify-content:space-between;align-items:center;">
                <label>
                    <input type="checkbox" ${f.required?'checked':''} 
                        onchange="fields[${i}].required=this.checked"> Required
                </label>
                <button class="btn btn-danger" type="button" onclick="fields.splice(${i},1);render()">Remove</button>
            </div>
        `;
        fieldsDiv.appendChild(wrap);
    });
}

function beforeSubmit(e){
    e.preventDefault();
    if(fields.length === 0){ alert('Add at least one field'); return; }
    document.getElementById('fields_json').value = JSON.stringify(fields);

    const form = e.target.closest('form');
    fields.forEach((f,i)=>{
        ['key','label','required'].forEach(k=>{
            const input = document.createElement('input');
            input.type='hidden';
            input.name=`fields[${i}][${k}]`;
            input.value=(k==='required')? (f.required?1:0) : f[k];
            form.appendChild(input);
        });
    });
    form.submit();
}
</script>
@endsection
