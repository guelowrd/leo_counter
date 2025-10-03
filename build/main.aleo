program leo_counter.aleo;

mapping counter:
    key as u8.public;
    value as u64.public;

function increment_counter:
    async increment_counter into r0;
    output r0 as leo_counter.aleo/increment_counter.future;

finalize increment_counter:
    get.or_use counter[42u8] 0u64 into r0;
    add r0 1u64 into r1;
    set r1 into counter[42u8];

constructor:
    assert.eq edition 0u16;
