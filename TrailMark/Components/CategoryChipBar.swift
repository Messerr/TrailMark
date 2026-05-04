//
//  CategoryChipBar.swift
//  TrailMark
//
//  Created by David Messer on 5/3/26.
//

import SwiftUI

struct CategoryChip: View {
	let category: SpotCategory
	let isSelected: Bool
	let action: () -> Void
	
	var body: some View {
		Button(action: action) {
			Label(category.label, systemImage: category.icon)
				.font(.caption.weight(.medium))
				.padding(.horizontal, 12)
				.padding(.vertical, 7)
				.background(
					isSelected ? category.color : Color(.systemGray5),
					in: Capsule()
				)
				.foregroundStyle(isSelected ? .white : .primary)
		}
		.buttonStyle(.plain)
	}
}

struct CategoryChipBar: View {
	@Binding var selected: Set<SpotCategory>
	
	var body: some View {
		ScrollView(.horizontal, showsIndicators: false) {
			HStack(spacing: 8) {
				ForEach(SpotCategory.allCases) { category in
					CategoryChip(
						category: category,
						isSelected: selected.contains(category)
					) {
						if selected.contains(category) {
							selected.remove(category)
						} else {
							selected.insert(category)
						}
					}
				}
			}
			.padding(.horizontal)
		}
	}
}

#Preview {
	@Previewable @State var selected: Set<SpotCategory> = [.park]
	
	CategoryChipBar(selected: $selected)
}
