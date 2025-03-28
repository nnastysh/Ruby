import React from 'react';

function AmountGroups(props) {
    return (
        <div>
            <h1>These amount groups are from the API</h1>
            {props.amountGroups && props.amountGroups.length > 0 ? (
                props.amountGroups.map((group) => (
                    <div key={group.id}>
                        <h2>Min: {group.min}, Max: {group.max}</h2>
                        <p>Created At: {group.created_at}</p>
                        <p>Updated At: {group.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No amount groups available</p>
            )}
        </div>
    );
}

export default AmountGroups;