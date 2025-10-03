// The 'test_leo_counter' test program.
import leo_counter.aleo;
program test_leo_counter.aleo {
    @test
    script test_it() {
        let result: u32 = leo_counter.aleo/main(1u32, 2u32);
        assert_eq(result, 3u32);
    }

    @test
    @should_fail
    transition do_nothing() {
        let result: u32 = leo_counter.aleo/main(2u32, 3u32);
        assert_eq(result, 3u32);
    }

    @noupgrade
    async constructor() {}
}
