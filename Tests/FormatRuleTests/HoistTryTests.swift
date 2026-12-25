//
//  FormatRuleTests
//
//  Copyright © 2026 Unpxre (GitHub: UnpxreTW)
//  Licensed under the MIT License. See LICENSE for details.
//
//  SPDX-License-Identifier: MIT

import SwiftStyleFormatCore
import Testing

@Suite("hoistTry")
private struct HoistTryTests {

	@Test
	private func `hoistTry .disable 返空陣列`() {
		let args = FormatRule.hoistTry(.off).cliArguments
		#expect(args.isEmpty)
	}

	@Test
	private func `hoistTry .enable（throwCapturing 預設 nil）只展開 --enable`() {
		let args = FormatRule.hoistTry(.on).cliArguments
		#expect(args == ["--enable", "hoistTry"])
	}

	@Test
	private func `hoistTry .enable throwCapturing 有值展開 --throwCapturing`() {
		let args = FormatRule.hoistTry(.on, throwCapturing: "expect").cliArguments
		#expect(args == [
			"--enable", "hoistTry",
			"--throwCapturing", "expect"
		])
	}
}
