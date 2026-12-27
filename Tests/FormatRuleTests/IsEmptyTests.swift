//
//  FormatRuleTests
//
//  Copyright © 2026 Unpxre (GitHub: UnpxreTW)
//  Licensed under the MIT License. See LICENSE for details.
//
//  SPDX-License-Identifier: MIT

import SwiftStyleFormatCore
import Testing

@Suite("isEmpty")
private struct IsEmptyTests {

	@Test
	private func `isEmpty .disable 返空陣列`() {
		#expect(FormatRule.isEmpty(.off).cliArguments.isEmpty)
	}

	@Test
	private func `isEmpty .enable 展開 --enable isEmpty`() {
		let args = FormatRule.isEmpty(.on).cliArguments
		#expect(args == ["--enable", "isEmpty"])
	}
}
