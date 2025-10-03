// The 'leo_counter' program.
program leo_counter.aleo {

    // Save counter value in slot 42 of a mapping, cause apparently I have to use mapping
    mapping counter: u8 => u64;

    async transition increment_counter() -> Future {
        return increment();
    }

    async function increment() {
        let current_value: u64 = Mapping::get_or_use(counter, 42u8, 0u64);
        Mapping::set(counter, 42u8, current_value + 1u64);
    }

    // This is the constructor for the program.
    // The constructor allows you to manage program upgrades.
    // It is called when the program is deployed or upgraded.
    // It is currently configured to **prevent** upgrades.
    // Other configurations include:
    //  - @admin(address="aleo1...")
    //  - @checksum(mapping="credits.aleo/fixme", key="0field")
    //  - @custom
    // For more information, please refer to the documentation: `https://docs.leo-lang.org/guides/upgradability`
    @noupgrade
    async constructor() {}
}
